import AppKit
import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: ContentViewModel
    let launchNow: (ManagedApp) -> Void
    @State private var showingRunningAppsSheet = false
    @State private var selectedAppIDs: Set<ManagedApp.ID> = []
    @AppStorage(Constants.successfulLaunchCountKey) private var successfulLaunchCount = 0
    @AppStorage(Constants.nextStarPromptKey) private var nextStarPrompt = 5
    @AppStorage(Constants.starPromptDismissedKey) private var starPromptDismissed = false
    @Environment(\.openURL) private var openURL
    @Environment(\.openSettings) private var openSettings
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        NavigationSplitView {
            CategoryListView(viewModel: viewModel)
        } detail: {
            detail
                .navigationTitle(viewModel.formatCategoryName(viewModel.selectedCategory ?? Constants.categoryAllApps))
                .toolbar { toolbarContent }
                .safeAreaInset(edge: .bottom, spacing: 0) { footerView }
        }
        .sheet(isPresented: $showingRunningAppsSheet) {
            RunningAppsSheet(contentViewModel: viewModel)
        }
        .alert("Something Went Wrong", isPresented: $viewModel.showingAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(viewModel.alertMessage)
        }
        .onAppear {
            MenuBarService.shared.openMainWindow = { [openWindow] in openWindow(id: Constants.mainWindowID) }
            MenuBarService.shared.openSettings = { [openSettings] in openSettings() }
            viewModel.refreshLoginItems()
        }
    }

    // MARK: - Detail

    /// The list stays the detail root even when empty: a non-scrolling root is sized
    /// to its content, which leaves the footer floating mid-window.
    private var detail: some View {
        List(selection: $selectedAppIDs) {
            ForEach(viewModel.filteredApps) { app in
                ManagedAppCell(app: viewModel.binding(for: app), viewModel: viewModel)
                    .tag(app.id)
            }
        }
        .listStyle(.inset)
        .contextMenu(forSelectionType: ManagedApp.ID.self) { ids in
            if ids.count == 1, let app = viewModel.filteredApps.first(where: { ids.contains($0.id) }) {
                if !viewModel.isRunning(app) {
                    Button("Launch Now") { launchNow(app) }
                }
                Button("Show in Finder") { viewModel.revealInFinder(app) }
                Divider()
            }
            if !ids.isEmpty {
                Button("Remove", role: .destructive) { remove(ids) }
            }
        }
        .onDeleteCommand { remove(selectedAppIDs) }
        .overlay {
            if viewModel.filteredApps.isEmpty {
                EmptyStateView(
                    addApp: viewModel.presentOpenPanel,
                    addFromRunningApps: { showingRunningAppsSheet = true }
                )
            }
        }
    }

    private func remove(_ ids: Set<ManagedApp.ID>) {
        ids.forEach(viewModel.removeApp(id:))
        selectedAppIDs.subtract(ids)
    }

    // MARK: - Toolbar

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItemGroup(placement: .primaryAction) {
            Button {
                showingRunningAppsSheet = true
            } label: {
                Label("Add from Running Apps", systemImage: "macwindow.badge.plus")
            }
            .help("Add from Running Apps")

            Button {
                viewModel.presentOpenPanel()
            } label: {
                Label("Add App", systemImage: "plus")
            }
            .help("Add App")
            .keyboardShortcut("o", modifiers: .command)

            SettingsLink {
                Label("Settings", systemImage: "gearshape")
            }
            .help("Settings")
        }
    }

    // MARK: - Footer

    private var footerView: some View {
        HStack(spacing: 8) {
            if !starPromptDismissed && successfulLaunchCount >= nextStarPrompt {
                Button {
                    openURL(URL(string: Constants.githubLink)!) { accepted in
                        if accepted { starPromptDismissed = true }
                    }
                } label: {
                    Label("Star on GitHub", systemImage: "star")
                        .foregroundStyle(Color.accentColor)
                }
                .layoutPriority(1)
                Button("Later") { nextStarPrompt = successfulLaunchCount + 20 }
                Button("Don’t Ask Again") { starPromptDismissed = true }
            }
            Spacer(minLength: 0)
            Link("Version \(appVersion)", destination: URL(string: Constants.githubLink)!)
        }
        .font(.footnote)
        .foregroundStyle(.secondary)
        .buttonStyle(.plain)
        .padding(.horizontal, 16)
        .padding(.vertical, 6)
        .background(.bar)
        .overlay(alignment: .top) { Divider() }
    }

    private var appVersion: String {
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        return "\(version) (\(build))"
    }
}
