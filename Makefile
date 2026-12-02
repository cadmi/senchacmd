.PHONY: build test tag push

IMAGE=cadmi/senchacmd
VERSION=8.1.0.61

build:
	docker buildx build --platform linux/amd64 -t $(IMAGE):$(VERSION) --load .

test:
	docker run --rm $(IMAGE):$(VERSION) sencha help

tag:
	docker tag $(IMAGE):$(VERSION) $(IMAGE):8.1
	docker tag $(IMAGE):$(VERSION) $(IMAGE):latest

push: tag
	docker push $(IMAGE):$(VERSION)
	docker push $(IMAGE):8.1
	docker push $(IMAGE):latest
