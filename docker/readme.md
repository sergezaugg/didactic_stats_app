# Docker - Build and Usage quick guide

* Docker command below are to build and use this repo in dev mode
* To build and run locally, install Docker Desktop or just Docker Engine (only Linux).
* Go to root-dir of this repo (relative paths used during build)

## 1. Build image 

```
docker build --no-cache -t didactic-stats-app:v0.0.0 -f docker/Dockerfile .
docker build            -t didactic-stats-app:v0.0.0 -f docker/Dockerfile .
```

## 2. Usage 

### 2.1 Creates container from image and start

```
docker run -d -p 50111:3838 --name stats-cont-v0-0-0 didactic-stats-app:v0.0.0
```

### 2.2 Local check/usage in browser 
http://localhost:50111  

### 2.3 Stop container
```
docker stop stats-cont-v0-0-0
```





