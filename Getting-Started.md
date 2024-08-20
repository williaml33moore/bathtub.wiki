1. Download and Install Bathtub
2. Setup your Environment
3. "Hello, World!"

Download and Install Bathtub
============================
There are two ways to download and install Bathtub: download a release or clone the Git repository.

The release is the recommended choice if you want to _use_ Bathtub.
The repository is the better choice if you want to _develop_ Bathtub.
The repository contains everything.
The release is a subset.

Download the Release
--------------------
View the available releases at <https://github.com/williaml33moore/bathtub/releases>.
Download the latest zip or tarball (tar.gz) from the Assets section to a suitable download directory.
You can use a web browser to download the file, or a command line tool like curl.
```
curl --location --remote-name https://github.com/williaml33moore/bathtub/archive/refs/tags/vX.Y.Z.zip
# or
curl --location --remote-name https://github.com/williaml33moore/bathtub/archive/refs/tags/vX.Y.Z.tar.gz
```
`curl` requires the `--location` option because GitHub stores the files at a different location than the URL.

Unpack the downloaded file with the appropriate tool.
```
unzip vX.Y.Z.zip
# or
tar xzvf vX.Y.Z.tar.gz
```
The resulting directory `bathtub-X.Y.Z` is your Bathtub VIP directory.
Move it to its final installation location.
```
mkdir -p /path/to/installation/dir
mv bathtub-X.Y.Z /path/to/installation/dir
ls /path/to/installation/dir/bathtub-X.Y.Z
```
