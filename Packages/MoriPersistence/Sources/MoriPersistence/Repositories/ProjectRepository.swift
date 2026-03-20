import Foundation
import MoriCore

public struct ProjectRepository: Sendable {
    private let store: JSONStore

    public init(store: JSONStore) {
        self.store = store
    }

    // MARK: - Read

    public func fetchAll() throws -> [Project] {
        store.data.projects
    }

    public func fetch(id: UUID) throws -> Project? {
        store.data.projects.first { $0.id == id }
    }

    // MARK: - Write

    public func save(_ project: Project) throws {
        store.mutate { data in
            if let index = data.projects.firstIndex(where: { $0.id == project.id }) {
                data.projects[index] = project
            } else {
                data.projects.append(project)
            }
        }
    }

    public func delete(id: UUID) throws {
        store.mutate { data in
            data.projects.removeAll { $0.id == id }
            data.worktrees.removeAll { $0.projectId == id }
        }
    }
}
