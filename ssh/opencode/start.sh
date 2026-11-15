#!/usr/bin/bash

#
# Start container with SSHD listening (use with ssh connect)
# - container starts, detaches, runs sshd, waits until killed
# - mounts various build directories
#

docker run -d \
	-p 2222:22 \
	-v /tmpBuild:/tmpBuild/ \
	-v /tmpLocal:/tmpLocal/ \
	-v ${HOME}/aidata/:/aidata \
	-v ${HOME}/aisrc/:/aidata/src \
	-v ${HOME}/aiout/:/aidata/out \
	-v /data/:/data \
	--hostname OpenCode \
	--name run-opencode \
	opencode

