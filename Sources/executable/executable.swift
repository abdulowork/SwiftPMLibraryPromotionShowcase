import consumerTransitive
import consumerDirect
import producer

@main
struct executable {
    static func main() {
        consumerTransitive()
        consumerDirect()
        producer()
    }
}
