walker hello {
    has name;

    can greet() {
        report "Hello, " + self.name;
    }
}

walker init {
    can main() {
        h = hello();
        h.name = "Titus";
        report h.greet();
    }
}
