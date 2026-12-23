import XCTest
@testable import Lunera

@MainActor
final class IconTests: XCTestCase {
  func testSameSite() {
    func key(_ s: String) -> String? { SiteIcons.key(URL(string: s)) }
    XCTAssertEqual(key("https://www.spiegel.de/politik"), "spiegel.de")
    XCTAssertEqual(key("https://m.youtube.com/"), key("https://www.youtube.com/"))
    XCTAssertNotEqual(key("https://de.wikipedia.org/"), key("https://de.wikibooks.org/"))
    XCTAssertEqual(key("https://www.de/"), "www.de")
    XCTAssertEqual(key("http://localhost:8080/bunt"), "localhost:8080")
    XCTAssertNil(key("about:blank"))
  }

  func testCandidates() {
    let page = URL(string: "https://www.example.org/karte?x=1")!
    let gone = (1...7).map { SiteIcons.Link(h: "https://www.example.org/weg\($0).png", a: 1, s: 20 * $0) }
    let list = SiteIcons.candidates(gone, page: page).map(\.absoluteString)
    XCTAssertEqual(list.first, "https://www.example.org/weg7.png")
    XCTAssertEqual(list.last, "https://www.example.org/favicon.ico")
    XCTAssertEqual(list.count, 6)
    let vector = [SiteIcons.Link(h: "https://www.example.org/zeichen.svg", a: 0, s: 0)]
    XCTAssertEqual(SiteIcons.candidates(vector, page: page).map(\.absoluteString), ["https://www.example.org/favicon.ico"])
    let same = SiteIcons.Link(h: "https://www.example.org/favicon.ico", a: 0, s: 0)
    XCTAssertEqual(SiteIcons.candidates([same, same], page: page).count, 1)
  }
}
