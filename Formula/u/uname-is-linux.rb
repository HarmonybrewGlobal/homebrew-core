class UnameIsLinux < Formula
  desc "System identity spoofing tool for OHOS: A Linux environment compatibility layer"
  homepage "https://gitcode.com/Harmonybrew/uname-is-linux"
  url "https://gitcode.com/Harmonybrew/uname-is-linux/releases/download/v1.0.0/uname-is-linux-1.0.0.tar.gz"
  sha256 "839e6de7b3154dce3a85d41394c19b100588f2dc388c41b425a51d2622d9dd98"
  license "BSD-2-Clause"

  keg_only "it is a library for explicit LD_PRELOAD injection and should not be linked globally"

  def install
    system ENV.cc, "-O2", "-fPIC", "-shared", "uname.c", "-o", "libuname.so"
    lib.install "libuname.so"
  end

  test do
    assert_predicate lib/"libuname.so", :exist?
  end
end
