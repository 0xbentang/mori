import Foundation
import MoriCore

public struct WorktreeRepository: Sendable {
    private let store: JSONStore

    public init(store: JSONStore) {
        self.store = store
    }

    // MARK: - Read

    public func fetchAll(forProject projectId: UUID) throws -> [Worktree] {
        store.data.worktrees.filter { $0.projectId == projectId }
    }

    public func fetch(id: UUID) throws -> Worktree? {
        store.data.worktrees.first { $0.id == id }
    }

    // MARK: - Write

    public func save(_ worktree: Worktree) throws {
        store.mutate { data in
            if let index = data.worktrees.firstIndex(where: { $0.id == worktree.id }) {
                data.worktrees[index] = worktree
            } else {
                data.worktrees.append(worktree)
            }
        }
    }

    public func delete(id: UUID) throws {
        store.mutate { data in
            data.worktrees.removeAll { $0.id == id }
        }
    }
}
