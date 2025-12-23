# It Works on My Machine

This project is a simple demonstration of a very common problem in software development:  
**“It works on my machine.”**

The idea is to show how Docker helps eliminate environment-related issues by packaging the
application together with everything it needs to run. If it works inside a Docker container,
it will work the same way on any machine that has Docker installed.

---

## Project Idea

Different machines often have different operating systems, runtime versions, and system
libraries. These differences can cause applications to behave inconsistently across
environments.

Docker solves this by creating a **reproducible and isolated environment**.  
This project uses a minimal Python application and runs it inside a Docker container to
prove that the behavior is consistent everywhere.

---

## Project Structure
```
it-works-on-my-machine/
├── app.py
├── Dockerfile
└── README.md
```

---

## Application

The application is intentionally simple. It only prints a message to the console:

```python
print("Hello, it work everywhere 😁")
```
The simplicity helps focus on the environment consistency rather than the code itself.

## Docker

The Docker image includes:
- A specific Python version
- The application code
- A predefined command to run the app
- This guarantees the same behavior on any machine.

## Build the Docker Image

Run the following command in the project root directory:
```bash
docker build -t it-works-on-my-machine:1.0 .
```

## Run the Application

Execute the container with:
```bash
docker run --rm it-works-on-my-machine:1.0
```

### Expected output:
```
Hello, it work everything 😁
```

## Conclusion

With Docker, the application environment is no longer implicit or dependent on a specific
developer machine. The result is predictable, portable, and reproducible software.

No more **“it works on my machine”.**