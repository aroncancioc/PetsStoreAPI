package examples.users;

import com.intuit.karate.junit5.Karate;

public class Usersrunner {

    @Karate.Test
    Karate getUsers() {
        return Karate.run("users").relativeTo(getClass());
    }
}
