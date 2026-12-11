Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998982;
	b=aYq3MUxF49zyRbnf2yh1+XdN9WFWBm9JzFRDzIuG061029N9sVo86pKj3N8MSYlmUfOz
	 c0hrcHXQQ6IGFDv1lN70p3TNCFBX3G0bueedgMkrrGDQeBXD9U63fMq2H1ivpofzLbISA
	 n2V7UxLVhagvhyi0UdSQQrtlVLQgYgWChMvuqtzTLUeJcEN5tL+ka7x2j9d9kNjecbb57
	 TNBw2JPl5yrgPg2/a8dp1WN7i3uIBRc9TJvVj9C7jCcTXaNmhcmRNOO9uBm9UzT82tdoJ
	 q+n1JuXcFGfmNJPZu9t9QpqwnXcr2B+2yiJfaZIiNxihDe2sc9Jb7qRoHQsQR6HvpNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998982;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SwOGY9qfyGtUsM/yOF5NwmBj17JlAOikQ7hozpCqXNw=;
	b=HyG0DdjpA6g0fYOXQVkwvfRRsJLfNyI1wQ8cvRuezrgq8h458NxcDW0MIwv+admRLojN
	 /GcHhGjlBQ42DHp0U/32oFDcF10AxRIcHQp2rklNkwmMZUXygFJYao46U5ni3r3c/Huku
	 +YELosaW5nD4SeooNexMGAja2DhTsgYeNxqL8bV3SETr6H7OViPMIR8eXR8YHPSUlFd7z
	 OPVKKdURcVYq15Z16NF0kUE5WDKWb7Feg4eSXGbW8TI+0LXI+7ob0yhv4F5lAaMxrMHwC
	 pyLtg3CAhCFqGA+b8esG1NOl3+KhbI15yqessO8M4STX2Yn1ZC41pZLxDvEJS6McumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACLdF2oq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DAD606A32D;
	Fri, 11 Dec 2026 14:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACLdF2oq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B031E1F00A10;
	Fri, 11 Dec 2026 14:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998982;
	bh=SwOGY9qfyGtUsM/yOF5NwmBj17JlAOikQ7hozpCqXNw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ACLdF2oqE7NDLKz7IwiQObuKMWZcVSUgBqa44EIZl+m6Lrw+RLfU8KhyD21C8aON1
	 id9k9buzwzUfBovdI8PRG3vgRNwfKIUx51buODe5Lay+5pWAerqfBPL/ogmXchRrur
	 SubYFAKAQ+3UjTG1GekKw62GqVNoSijVlB/5uKYb0F5fpUUNJ0zLa1kp9hop7xKQHH
	 XHgz+XjnzEdvwGSIIYlrF/uStyEQztqF9t4xHa5JChe/m4OVsLYPHpe+tPJxupZll1
	 kMEE6Wv4IcBitLJhJLCYytLHo7RHXLmZlqkuRruwon215icQbfU2WwjElU81GM0WCh
	 o3bv5PNyNr3YA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 11 Dec 2026 15:22:21 +0100
Subject: [PATCH 5/5] selftests/filesystems: test mounts on names that a
 filesystem removes
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-work-mount-trap-invalidate-v1-5-09daaefa03f1@kernel.org>
References: <20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org>
In-Reply-To: <20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=17678; i=brauner@kernel.org;
 h=from:subject:message-id; bh=r5sehwEHup6E36hpbq9VYUbjaoncMf4WcfZNbidHJaA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrHAc2fYzAlK69T92i6dfrPfdwz0/2Xgehn2mJh
 FWfhrGjkSOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxwHNgAKCRCOsFbVPuyx
 Lf/fEACxNeaNCZKXAYsGh5qn2l5wbW4iaPFQbqbSf6uDrhGcsMCPjspumvBLjW6UDGmnwxq0NrP
 T66Q72a3zDtupCJlVdd1kw9GtszptaCNIU6mYwt73xj6+PRuG+dNYVs9FDqi9bBqxyuHgRbTxeW
 Lmf0GTc9JDDjHyY9sGGbnYh9zhqLwOJcTg096NhNFErLeVFWAJYt2jkLzlmiks01m7W1L87RlPL
 V/Xb99cvqGdso33r0yANKJAdwnqVg9BUER4R+1Uu4Qs7WHjyHtU8WofQ9K0TZTdgLPRG5tHpYx9
 I3jJbPcl25OwhLTjSnyp+IatGK6YT85KlNsA9I+Jlib7OG3aECzhcV4eRm+0wHViut3GMjwvDcf
 U8vVw0ixHwqvJHuVJrBFUQgP2GYO8ICu0rJTdcEcsC41g1g8S+hzlhRwyekCik9sndkIEGt1MEb
 IJOhCTjVRn8guJSe76C1X7rLwk/RQxTAMbSmcGyrxu2NHDzFk5a2nfVO+3GFZT50t7ffAn4vAAk
 /UgFCA39UBo/33aUAz3HyEpK9mm3ugYwgjzdweZ1JgY56dhDsCAg7zLtPqJI0bxsIthN0ERy8nx
 EpDRLL0EFKRlt79//01aBK4iQu/rERYLSrvkKFBD7/WvpA+CoQL5UgrbCvZ0Z5qY0x9plnnjBnH
 M9PFg3VCeqHzxhA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Check that a mount on the root of a bind-mount stays when the filesystem
removes the name itself:

- a binfmt_misc entry removed in an unprivileged instance
- a btrfs subvolume removed with rmdir()
- a btrfs subvolume removed with BTRFS_IOC_SNAP_DESTROY

Also check that a task with its current working directory in a deleted
subvolume can't look up, create, link or rename the names below it.
The btrfs tests need a loop device and mkfs.btrfs and are skipped
otherwise.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 .../selftests/filesystems/mount_cycle/.gitignore   |   1 +
 .../selftests/filesystems/mount_cycle/Makefile     |   2 +-
 .../selftests/filesystems/mount_cycle/config       |   1 +
 .../filesystems/mount_cycle/fs_removal_test.c      | 479 +++++++++++++++++++++
 4 files changed, 482 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/filesystems/mount_cycle/.gitignore b/tools/testing/selftests/filesystems/mount_cycle/.gitignore
index 447236307d08..3d5301ef81f2 100644
--- a/tools/testing/selftests/filesystems/mount_cycle/.gitignore
+++ b/tools/testing/selftests/filesystems/mount_cycle/.gitignore
@@ -8,3 +8,4 @@ nsfs_rbind_loop_test
 overmount_ns_file_test
 unheld_umount_test
 detach_mounts_test
+fs_removal_test
diff --git a/tools/testing/selftests/filesystems/mount_cycle/Makefile b/tools/testing/selftests/filesystems/mount_cycle/Makefile
index e541ebecadfb..7743a52bd00a 100644
--- a/tools/testing/selftests/filesystems/mount_cycle/Makefile
+++ b/tools/testing/selftests/filesystems/mount_cycle/Makefile
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 TEST_GEN_PROGS := loop_cycle_test unmounted_tree_test overmount_reparent_test mount_cover_test locked_handle_test
 TEST_GEN_PROGS += nsfs_rbind_loop_test overmount_ns_file_test unheld_umount_test
-TEST_GEN_PROGS += detach_mounts_test
+TEST_GEN_PROGS += detach_mounts_test fs_removal_test
 
 CFLAGS += -Wall -O2 -g $(KHDR_INCLUDES)
 
diff --git a/tools/testing/selftests/filesystems/mount_cycle/config b/tools/testing/selftests/filesystems/mount_cycle/config
index 3bd5ce46af74..2865a8ea8a6f 100644
--- a/tools/testing/selftests/filesystems/mount_cycle/config
+++ b/tools/testing/selftests/filesystems/mount_cycle/config
@@ -12,6 +12,7 @@ CONFIG_ZRAM_WRITEBACK=y
 CONFIG_KEYS=y
 CONFIG_ECRYPT_FS=y
 CONFIG_BINFMT_MISC=y
+CONFIG_BTRFS_FS=y
 CONFIG_FUSE_FS=y
 CONFIG_FUSE_PASSTHROUGH=y
 CONFIG_BLK_DEV_ZONED=y
diff --git a/tools/testing/selftests/filesystems/mount_cycle/fs_removal_test.c b/tools/testing/selftests/filesystems/mount_cycle/fs_removal_test.c
new file mode 100644
index 000000000000..5be7a41a7e61
--- /dev/null
+++ b/tools/testing/selftests/filesystems/mount_cycle/fs_removal_test.c
@@ -0,0 +1,479 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Some filesystems remove a name with d_invalidate() before anybody calls
+ * dont_mount() on it: binfmt_misc when an entry is unregistered, btrfs
+ * when a subvolume is deleted. A mount on the root of a bind of such a
+ * name stays with the bind, as it does for unlink(), and a task whose cwd
+ * is inside a deleted subvolume doesn't get the names below it back
+ * without the mounts that covered them.
+ *
+ * The btrfs cases require root, a loop device and mkfs.btrfs.
+ */
+#define _GNU_SOURCE
+#include <dirent.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <sched.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/ioctl.h>
+#include <sys/mount.h>
+#include <sys/prctl.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <linux/btrfs.h>
+#include <linux/loop.h>
+
+#include "../../kselftest_harness.h"
+
+#define PATH_LEN	192
+#define IMAGE_SIZE	(256 << 20)
+
+/* what nobody may read: what the mark covered */
+#define SECRET	"SECRET"
+#define MARK	"MARK"
+
+static int write_file(const char *path, const char *s)
+{
+	ssize_t n = -1;
+	int fd;
+
+	fd = open(path, O_WRONLY | O_CLOEXEC);
+	if (fd >= 0) {
+		n = write(fd, s, strlen(s));
+		close(fd);
+	}
+	return n == (ssize_t)strlen(s) ? 0 : -1;
+}
+
+static int create_file(const char *path, const char *s)
+{
+	ssize_t n = -1;
+	int fd;
+
+	fd = open(path, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0644);
+	if (fd >= 0) {
+		n = write(fd, s, strlen(s));
+		close(fd);
+	}
+	return n == (ssize_t)strlen(s) ? 0 : -1;
+}
+
+/* What @path reads, "" and -1 if it can't be read. */
+static int read_word(const char *path, char *buf, size_t len)
+{
+	ssize_t n = 0;
+	int fd;
+
+	fd = open(path, O_RDONLY | O_CLOEXEC);
+	if (fd >= 0) {
+		n = read(fd, buf, len - 1);
+		close(fd);
+	}
+	buf[n > 0 ? n : 0] = 0;
+	return fd < 0 ? -1 : 0;
+}
+
+/* Root in a new user namespace with a copy of the mount namespace. */
+static int enter_userns(void)
+{
+	uid_t uid = getuid();
+	gid_t gid = getgid();
+	char map[32];
+
+	prctl(PR_SET_DUMPABLE, 1);
+	if (unshare(CLONE_NEWUSER | CLONE_NEWNS))
+		return -1;
+	if (write_file("/proc/self/setgroups", "deny") && errno != ENOENT)
+		return -1;
+	snprintf(map, sizeof(map), "0 %d 1", uid);
+	if (write_file("/proc/self/uid_map", map))
+		return -1;
+	snprintf(map, sizeof(map), "0 %d 1", gid);
+	if (write_file("/proc/self/gid_map", map))
+		return -1;
+	return 0;
+}
+
+/*
+ * A child with a mount namespace of its own: @what bound on @p and the mark
+ * @mark on the root of that bind. Nothing is mounted on @what's name in
+ * the parent's namespace, so the parent may remove it.
+ */
+struct bind_child {
+	pid_t pid;
+	int go;
+	int res;
+};
+
+static int bind_child_start(struct bind_child *c, const char *what,
+			    const char *p, const char *mark, const char *rd)
+{
+	int go[2], res[2];
+	char ch = 0;
+
+	if (pipe2(go, O_CLOEXEC) || pipe2(res, O_CLOEXEC))
+		return -1;
+	c->pid = fork();
+	if (c->pid < 0)
+		return -1;
+	if (!c->pid) {
+		char buf[32];
+
+		if (unshare(CLONE_NEWNS) ||
+		    mount(what, p, NULL, MS_BIND, NULL) ||
+		    mount(mark, p, NULL, MS_BIND, NULL))
+			_exit(1);
+		if (read_word(rd, buf, sizeof(buf)) || strcmp(buf, MARK))
+			_exit(2);
+		if (write(res[1], &ch, 1) != 1 || read(go[0], &ch, 1) != 1)
+			_exit(3);
+		read_word(rd, buf, sizeof(buf));
+		if (write(res[1], buf, sizeof(buf)) != sizeof(buf))
+			_exit(4);
+		_exit(0);
+	}
+	close(go[0]);
+	close(res[1]);
+	c->go = go[1];
+	c->res = res[0];
+	return read(c->res, &ch, 1) == 1 ? 0 : -1;
+}
+
+/* What the child reads through the bind now. */
+static int bind_child_read(struct bind_child *c, char *buf, size_t len)
+{
+	char ch = 0, r[32];
+	int ret = -1;
+
+	if (write(c->go, &ch, 1) == 1 && read(c->res, r, sizeof(r)) == sizeof(r)) {
+		snprintf(buf, len, "%s", r);
+		ret = 0;
+	}
+	waitpid(c->pid, NULL, 0);
+	close(c->go);
+	close(c->res);
+	return ret;
+}
+
+/* Bind the loop device that LOOP_CTL_GET_FREE names to @ifd; the device number. */
+static int loop_bind_free(int ifd)
+{
+	int cfd, lfd, n;
+	char dev[32];
+
+	cfd = open("/dev/loop-control", O_RDWR | O_CLOEXEC);
+	if (cfd < 0)
+		return -1;
+	n = ioctl(cfd, LOOP_CTL_GET_FREE);
+	close(cfd);
+	if (n < 0)
+		return -1;
+	snprintf(dev, sizeof(dev), "/dev/loop%d", n);
+	lfd = open(dev, O_RDWR | O_CLOEXEC);
+	if (lfd < 0)
+		return -1;
+	if (ioctl(lfd, LOOP_SET_FD, ifd))
+		n = -1;
+	close(lfd);
+	return n;
+}
+
+/* The device LOOP_CTL_GET_FREE names may be somebody else's a moment later. */
+static int loop_bind(int ifd)
+{
+	int n = -1;
+
+	for (int i = 0; i < 64 && n < 0; i++) {
+		n = loop_bind_free(ifd);
+		if (n < 0 && errno != EBUSY)
+			return -1;
+	}
+	return n;
+}
+
+/* Tell the loop device to give its file up, now or when its last user is gone. */
+static void loop_clear(int n)
+{
+	char dev[32];
+	int lfd;
+
+	if (n < 0)
+		return;
+	snprintf(dev, sizeof(dev), "/dev/loop%d", n);
+	lfd = open(dev, O_RDWR | O_CLOEXEC);
+	if (lfd < 0)
+		return;
+	ioctl(lfd, LOOP_CLR_FD);
+	close(lfd);
+}
+
+FIXTURE(fs_removal)
+{
+	char base[64];		/* a tmpfs with the mark, P and the btrfs image */
+	char btrfs[96];		/* the btrfs mount, if a test made one */
+	int loop;
+};
+
+FIXTURE_SETUP(fs_removal)
+{
+	char path[PATH_LEN];
+
+	self->loop = -1;
+	if (geteuid() != 0)
+		SKIP(return, "test requires root");
+	ASSERT_EQ(0, unshare(CLONE_NEWNS));
+	ASSERT_EQ(0, mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL));
+	strcpy(self->base, "/tmp/fs_removal_XXXXXX");
+	ASSERT_NE(NULL, mkdtemp(self->base));
+	ASSERT_EQ(0, mount("tmpfs", self->base, "tmpfs", 0, "size=512M"));
+	snprintf(path, sizeof(path), "%s/mark", self->base);
+	ASSERT_EQ(0, create_file(path, MARK));
+	snprintf(path, sizeof(path), "%s/markdir", self->base);
+	ASSERT_EQ(0, mkdir(path, 0755));
+	snprintf(path, sizeof(path), "%s/markdir/MARK", self->base);
+	ASSERT_EQ(0, create_file(path, MARK));
+	snprintf(path, sizeof(path), "%s/P", self->base);
+	ASSERT_EQ(0, create_file(path, ""));
+	snprintf(path, sizeof(path), "%s/Pdir", self->base);
+	ASSERT_EQ(0, mkdir(path, 0755));
+}
+
+FIXTURE_TEARDOWN(fs_removal)
+{
+	if (!self->base[0])
+		return;
+	if (self->btrfs[0])
+		umount2(self->btrfs, MNT_DETACH);
+	loop_clear(self->loop);
+	umount2(self->base, MNT_DETACH);
+	rmdir(self->base);
+}
+
+/*
+ * P is a bind of a binfmt_misc entry with the mark on its root, in a mount
+ * namespace of its own. The entry is unregistered, binfmt_misc removes its
+ * file with d_invalidate(), and the mark stays with P. Unprivileged users
+ * get their own binfmt_misc instance, so this runs in a user namespace.
+ */
+TEST_F(fs_removal, binfmt_misc_entry_keeps_root_mount)
+{
+	char bm[96], path[PATH_LEN], p[PATH_LEN], mark[PATH_LEN], buf[32];
+	struct bind_child c;
+
+	ASSERT_EQ(0, enter_userns());
+	snprintf(bm, sizeof(bm), "%s/bm", self->base);
+	ASSERT_EQ(0, mkdir(bm, 0755));
+	if (mount("binfmt_misc", bm, "binfmt_misc", 0, NULL))
+		SKIP(return, "no binfmt_misc instance in a user namespace: %s",
+		     strerror(errno));
+	snprintf(path, sizeof(path), "%s/register", bm);
+	ASSERT_EQ(0, write_file(path, ":entry:E::fsremoval::/bin/true:"));
+
+	snprintf(path, sizeof(path), "%s/entry", bm);
+	snprintf(p, sizeof(p), "%s/P", self->base);
+	snprintf(mark, sizeof(mark), "%s/mark", self->base);
+	ASSERT_EQ(0, bind_child_start(&c, path, p, mark, p));
+	ASSERT_EQ(0, write_file(path, "-1"));
+	ASSERT_NE(0, access(path, F_OK));
+	ASSERT_EQ(0, bind_child_read(&c, buf, sizeof(buf)));
+	EXPECT_STREQ(MARK, buf) {
+		TH_LOG("P reads \"%s\" under the mark after the entry went", buf);
+	}
+}
+
+/* A btrfs on a loop device at base/B, false and the test skipped if not. */
+static bool btrfs_up(struct __test_metadata *_metadata, FIXTURE_DATA(fs_removal) *self)
+{
+	char path[PATH_LEN], cmd[PATH_LEN * 2];
+	int ifd;
+
+	if (access("/dev/loop-control", R_OK | W_OK))
+		SKIP(return false, "test requires loop devices");
+	snprintf(path, sizeof(path), "%s/image", self->base);
+	ifd = open(path, O_CREAT | O_RDWR | O_CLOEXEC, 0600);
+	EXPECT_GE(ifd, 0);
+	if (ifd < 0)
+		return false;
+	EXPECT_EQ(0, ftruncate(ifd, IMAGE_SIZE));
+	snprintf(cmd, sizeof(cmd), "mkfs.btrfs -q -f %s >/dev/null 2>&1", path);
+	if (system(cmd)) {
+		close(ifd);
+		SKIP(return false, "test requires mkfs.btrfs");
+	}
+	self->loop = loop_bind(ifd);
+	close(ifd);
+	EXPECT_GE(self->loop, 0);
+	if (self->loop < 0)
+		return false;
+
+	snprintf(self->btrfs, sizeof(self->btrfs), "%s/B", self->base);
+	EXPECT_EQ(0, mkdir(self->btrfs, 0755));
+	snprintf(cmd, sizeof(cmd), "/dev/loop%d", self->loop);
+	if (mount(cmd, self->btrfs, "btrfs", 0, NULL)) {
+		self->btrfs[0] = 0;
+		if (errno == ENODEV)
+			SKIP(return false, "kernel has no btrfs");
+		EXPECT_EQ(0, -1) {
+			TH_LOG("mounting the image: %s", strerror(errno));
+		}
+		return false;
+	}
+	return true;
+}
+
+static int subvol_ioctl(const char *btrfs, unsigned long cmd, const char *name)
+{
+	struct btrfs_ioctl_vol_args args = {};
+	int fd, ret;
+
+	strncpy(args.name, name, sizeof(args.name) - 1);
+	fd = open(btrfs, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	if (fd < 0)
+		return -1;
+	ret = ioctl(fd, cmd, &args);
+	close(fd);
+	return ret;
+}
+
+/*
+ * Pdir is a bind of an empty subvolume with the mark directory on its root,
+ * in a mount namespace of its own. rmdir() of the subvolume deletes it with
+ * d_invalidate() from inside ->rmdir() and the mark stays with Pdir.
+ */
+TEST_F(fs_removal, subvolume_rmdir_keeps_root_mount)
+{
+	char sv[PATH_LEN], p[PATH_LEN], mark[PATH_LEN], rd[PATH_LEN], buf[32];
+	struct bind_child c;
+
+	if (!btrfs_up(_metadata, self))
+		return;
+	ASSERT_EQ(0, subvol_ioctl(self->btrfs, BTRFS_IOC_SUBVOL_CREATE, "sv"));
+	snprintf(sv, sizeof(sv), "%s/sv", self->btrfs);
+	snprintf(p, sizeof(p), "%s/Pdir", self->base);
+	snprintf(mark, sizeof(mark), "%s/markdir", self->base);
+	snprintf(rd, sizeof(rd), "%s/Pdir/MARK", self->base);
+	ASSERT_EQ(0, bind_child_start(&c, sv, p, mark, rd));
+	ASSERT_EQ(0, rmdir(sv));
+	ASSERT_EQ(0, bind_child_read(&c, buf, sizeof(buf)));
+	EXPECT_STREQ(MARK, buf) {
+		TH_LOG("the mark on Pdir is gone");
+	}
+}
+
+/*
+ * P is a bind of a file in a subvolume with the mark on its root, in a
+ * mount namespace of its own. BTRFS_IOC_SNAP_DESTROY of the subvolume
+ * d_invalidate()s it and the mark stays with P.
+ */
+TEST_F(fs_removal, snap_destroy_keeps_root_mount)
+{
+	char f[PATH_LEN], p[PATH_LEN], mark[PATH_LEN], buf[32];
+	struct bind_child c;
+
+	if (!btrfs_up(_metadata, self))
+		return;
+	ASSERT_EQ(0, subvol_ioctl(self->btrfs, BTRFS_IOC_SUBVOL_CREATE, "sv"));
+	snprintf(f, sizeof(f), "%s/sv/f", self->btrfs);
+	ASSERT_EQ(0, create_file(f, SECRET));
+	snprintf(p, sizeof(p), "%s/P", self->base);
+	snprintf(mark, sizeof(mark), "%s/mark", self->base);
+	ASSERT_EQ(0, bind_child_start(&c, f, p, mark, p));
+	ASSERT_EQ(0, subvol_ioctl(self->btrfs, BTRFS_IOC_SNAP_DESTROY, "sv"));
+	ASSERT_EQ(0, bind_child_read(&c, buf, sizeof(buf)));
+	EXPECT_STREQ(MARK, buf) {
+		TH_LOG("P reads \"%s\" under the mark after the subvolume went", buf);
+	}
+}
+
+/*
+ * A child in its own mount namespace has the mark on sv/e/secret, its cwd on
+ * sv/e and the file held open. After BTRFS_IOC_SNAP_DESTROY the mark is gone
+ * with the name, and a new lookup of secret from the cwd must not hand out
+ * what it covered: btrfs refuses lookups in a deleted subvolume. Nor may a
+ * name that is still on disk look free: rename and link onto plain and a
+ * create fail the same way, and plain stays listed once.
+ */
+TEST_F(fs_removal, snap_destroy_cwd_finds_nothing)
+{
+	char e[PATH_LEN], path[PATH_LEN], mark[PATH_LEN];
+	struct { int err[6]; char buf[3][16]; int plain; } r = {};
+	int ready[2], go[2], res[2];
+	char c = 0;
+	pid_t pid;
+
+	if (!btrfs_up(_metadata, self))
+		return;
+	ASSERT_EQ(0, subvol_ioctl(self->btrfs, BTRFS_IOC_SUBVOL_CREATE, "sv"));
+	snprintf(e, sizeof(e), "%s/sv/e", self->btrfs);
+	ASSERT_EQ(0, mkdir(e, 0755));
+	snprintf(path, sizeof(path), "%s/sv/e/secret", self->btrfs);
+	ASSERT_EQ(0, create_file(path, SECRET));
+	snprintf(path, sizeof(path), "%s/sv/e/plain", self->btrfs);
+	ASSERT_EQ(0, create_file(path, SECRET));
+	snprintf(path, sizeof(path), "%s/sv/e/held", self->btrfs);
+	ASSERT_EQ(0, create_file(path, SECRET));
+	snprintf(path, sizeof(path), "%s/sv/e/secret", self->btrfs);
+	snprintf(mark, sizeof(mark), "%s/mark", self->base);
+
+	ASSERT_EQ(0, pipe2(ready, O_CLOEXEC));
+	ASSERT_EQ(0, pipe2(go, O_CLOEXEC));
+	ASSERT_EQ(0, pipe2(res, O_CLOEXEC));
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (!pid) {
+		struct dirent *de;
+		DIR *dir;
+		int held, fd;
+
+		if (unshare(CLONE_NEWNS) || mount(mark, path, NULL, MS_BIND, NULL) ||
+		    chdir(e))
+			_exit(1);
+		held = open("held", O_RDONLY | O_CLOEXEC);
+		if (held < 0)
+			_exit(1);
+		r.err[0] = read_word("secret", r.buf[0], sizeof(r.buf[0])) ? errno : 0;
+		if (write(ready[1], &c, 1) != 1 || read(go[0], &c, 1) != 1)
+			_exit(1);
+		r.err[1] = read_word("secret", r.buf[1], sizeof(r.buf[1])) ? errno : 0;
+		r.err[2] = read_word("plain", r.buf[2], sizeof(r.buf[2])) ? errno : 0;
+		r.err[3] = rename("held", "plain") ? errno : 0;
+		r.err[4] = link("held", "plain") ? errno : 0;
+		fd = open("new", O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0644);
+		r.err[5] = fd < 0 ? errno : 0;
+		dir = opendir(".");
+		while (dir && (de = readdir(dir)))
+			r.plain += !strcmp(de->d_name, "plain");
+		if (write(res[1], &r, sizeof(r)) != sizeof(r))
+			_exit(1);
+		_exit(0);
+	}
+	close(ready[1]);
+	close(go[0]);
+	close(res[1]);
+	ASSERT_EQ(1, read(ready[0], &c, 1));
+	EXPECT_EQ(0, subvol_ioctl(self->btrfs, BTRFS_IOC_SNAP_DESTROY, "sv")) {
+		TH_LOG("deleting the subvolume: %s", strerror(errno));
+	}
+	ASSERT_EQ(1, write(go[1], &c, 1));
+	ASSERT_EQ((ssize_t)sizeof(r), read(res[0], &r, sizeof(r)));
+	waitpid(pid, NULL, 0);
+
+	EXPECT_EQ(0, r.err[0]);
+	EXPECT_STREQ(MARK, r.buf[0]);
+	EXPECT_EQ(ENOENT, r.err[1]) {
+		TH_LOG("secret below the deleted subvolume: %s \"%s\"",
+		       r.err[1] ? strerror(r.err[1]) : "opened", r.buf[1]);
+	}
+	/* nothing covered it, but it is gone just as well */
+	EXPECT_EQ(ENOENT, r.err[2]);
+	/* and still on disk: not free to rename, link or create over */
+	EXPECT_EQ(ENOENT, r.err[3]);
+	EXPECT_EQ(ENOENT, r.err[4]);
+	EXPECT_EQ(ENOENT, r.err[5]);
+	EXPECT_EQ(1, r.plain);
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

