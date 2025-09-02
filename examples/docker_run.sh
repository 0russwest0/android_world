docker run --rm \
    --device /dev/kvm \
    --name android-world \
    -p 5000:5000 \
    -v android-sdk:/opt/android \
    android-world