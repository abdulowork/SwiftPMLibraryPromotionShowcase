nonisolated(unsafe) private var state = 0

public func producer() {
    print(state)
    state += 1
}

public class ImplicitObjcClass {
    
}
