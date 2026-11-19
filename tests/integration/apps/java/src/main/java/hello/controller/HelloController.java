package hello.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.util.HtmlUtils;

@RestController
class HelloController {

  @RequestMapping("/")
  ResponseEntity<String> getPet() {
    String username = HtmlUtils.htmlEscape(System.getenv("SPACE_USERNAME"));
    String password = HtmlUtils.htmlEscape(System.getenv("SPACE_PASSWORD"));
    String body =
        "<h1>Visit us @ www.conjur.org!</h1>\n" +
        "<h3>Space-wide Secrets</h3>\n" +
        "<p>Database Username: " + username + "</p>\n" +
        "<p>Database Password: " + password + "</p>";

    return ResponseEntity.ok().body(body);
  }
}
