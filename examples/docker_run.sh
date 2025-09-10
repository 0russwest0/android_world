docker run --rm \
    --device /dev/kvm \
    --name android-world \
    -e AUTORUN=true \
    -p 5000:5000 \
    -v android-sdk:/opt/android \
    android-world

# docker run -it --rm \
#     --name android-setup \
#     --device /dev/kvm \
#     -e AUTORUN=false \
#     -v android-sdk:/opt/android \
#     android-world