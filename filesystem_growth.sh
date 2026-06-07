#!/bin/bash

du -sh /* 2>/dev/null | sort -hr | head -20
