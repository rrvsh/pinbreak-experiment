use askama::Template;
use axum::{Router, response::Html, routing::get};

#[derive(Template)]
#[template(path = "hello.jinja")]
struct HelloTemplate<'a> {
    name: &'a str,
}

#[tokio::main]
async fn main() {
    let app = Router::new().route("/", get(hello));
    let listener = tokio::net::TcpListener::bind("0.0.0.0:8000").await.unwrap();

    println!("Startup complete. Listening on port 8000.");
    axum::serve(listener, app).await.unwrap();
}

async fn hello() -> Html<String> {
    let hello = HelloTemplate { name: "Rafiq" };
    Html(hello.render().unwrap())
}
