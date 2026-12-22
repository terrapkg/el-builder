FROM almalinux:10-kitten

COPY dnf.conf /etc/dnf/dnf.conf

RUN dnf install -y --nogpgcheck --repo=terra terra-gpg-keys && \
dnf install -y --repo=extras-common epel-release && \
dnf update -y --refresh && \
dnf install -y \
anda \
anda-srpm-macros \
bzip2 \
cargo4rpm \
cpio \
diffutils \
dnf-plugins-core \
epel-rpm-macros \
fuse-overlayfs \
gh \
info \
jq \
lld \
mold \
oglyad \
patch \
podman \
redhat-rpm-config \
rpm-build \
subatomic-cli \
terra-appstream-helper \
terra-cli-tools \
terra-mock-configs \
unzip \
util-linux \
wget \
which && \
dnf clean packages dbcache
