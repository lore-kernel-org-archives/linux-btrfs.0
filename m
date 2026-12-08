Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692059;
	b=SF1kRSnSmTV2tIBMOXQnD8XBFYObRYKF6eOpmNfQwos7KhUNimktrVyPZPWREXMd+H5H
	 RG9CRISZEV8Ht7IFLFzblixq68UQXu68PVudXhV0BnBei1tkl2f1wdpDOKCAgQnB1d2cz
	 FXsqWpX075Zh207qt3S7ch8fx38y1GxcSfzHA2FWmOg/d547dQ6POc+F653tsSMwB6ihG
	 8w53gRegUFQIL+wnxJ/duxg5HBRLgsygSIZ1gA6nIPKjni8kDAtNC7BqehlqRzIC8m9uW
	 CFv0lAPZgc+JuyhNSTzcWvh8WBC/aRIf6wFw2jG4fc+cOWpYAU61dTWVhwoyzdNnzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692059;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=0EEpGuBuGMglaEywk0M9ZIvia2bDXrWX1KJbwEXmvT8=;
	b=Q2eKJA8LNqya5bojwfF+EnBbMkwmcA7Z2F6fwQ/K9YBJbSit478+PZDO4vtyYc6OvZU3
	 C2VXucufs5N8MXcUNoKBWkp8yHpWRkIMCXGpEq6sOsAntgGR03encSElFqyGh7ZOuwt84
	 3+OyBFxxf1t6PhJHA4TH6IDWAEDOYC9Ozo5a4PzVTYtUaiN0KqYIQ+1eW4wRAfuNAtkHy
	 jgvb4epvWyhHDRsohSYxToeZScZQ5zn72hMVpLeV2tCVLBIP8A6IihpX+UqlY2EUxjvTC
	 m4SXgmk6AxR3ZkUER8IKlBOavPqmty5xrqeDdefB8swY5lVwIZPkD/8MI8d7qTdsqpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=RQGjMGhj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JRnikQPr;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4C4606A336
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C4C4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=RQGjMGhj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JRnikQPr
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 379F9EC022E
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 20:07:37 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 20:07:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796692057; x=
	1796778457; bh=0EEpGuBuGMglaEywk0M9ZIvia2bDXrWX1KJbwEXmvT8=; b=R
	QGjMGhjqyYIVNWnttnx8px87I95ND89teCMfH0zFaOg2d+zgFZ/DoRBsqnXftuiD
	qqFQG7RZ68gGZ4BXhKrlpm3uK7GTODNBlzQf9LyDBhU//tNaZZ0E1RD6lQ3rs+e6
	xqghsTpLBa7IOkY0koaS1VSABeuqBTTKk6MEXBQPrZ4PnierJoECUDPyAW6dTVhG
	JmxcEEQZV1FGCMpYottcAP3adU5NUDuTHudHX9g2tE5XI3GU6xzm9/Wxq6JdqP0c
	uyyJGECNHBJTblupDUOuJ50Edoc+aTIufM0bHTRt0X4y5+5Z8fLyWkcqo/JO+eGX
	7qQgRbNtIY/uirBu+eB2A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796692057; x=1796778457; bh=0EEpGuBuGMglaEywk0M9ZIvia2bD
	XrWX1KJbwEXmvT8=; b=JRnikQPrC6bqZsCjIrbhZYk9nmnmV4lAZ/Ympzqbq4Vd
	XLqJjDFd2zC6ICfND5reAplZV3hlbgeu07V56cW6zpNinlccRENWW1l/YWuS59wN
	Xe2VDs/07NW49SGgeO/I8I+ml/nqTCBgF8kcUlazYiX5UcHLD3vKWIVAvqD0I+gI
	QhLzVCPIJ51uhkF8AkTZ6iNlDgPVKDQm2XticLAG3oh67mxpQFUVvbMpD3+5OIyz
	hqrLKx8CRysC6pQQobCnzCLbv1iibW2lE2NUIQWns57ar+gDltOuWKf6mIblExpx
	6JLW3QDAqn/2Q9ewJhv+On5Sb2uxfqxEv/E1Yr03Ow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796692057; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:IvFMPFBLsdA1WniD9GlyI1K4KGzOE/bjX9y3gRh7YQaTHa7
	D0+Azh2SXr/xws96Ao4ujpk/3svxjaJhYX4BeelYwBJkMfbf3PwbvHZRXhsgyJsC
	0EOP9SdVui6/Z3d/VLKksuTswZgtjG62SQd7FxGrVGlpcz6fCJCPPIxC9lN1Tsio
	87As9fAvjLixT7E4Vod/TmW+cPoECeCKCMINRrNZjySVlfxSA6sO1gOd35CEU+gK
	C2nhLD3hTrpt/0uYIJZKRfMXFyvv+KJ6pqiY4wKoj0nBwbr59Mm+XubeEiF4ZMyA
	RihM2gz1DlQpkmGQwrfbxjpHAoicTkoHSCCKExA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wdEUEvNiGMW5KXVz+kWrQABurZqUwQblRitD8nYtnxE=:OGWahPOd1BqjmMPyVjueJ788Etk0MRQDJEJnGcaOa2I=;
X-ME-Sender: <xms:WVgXa41KYeNDlqBMtnRpsktNvWmLU6rKNSgbSNVeLuCS42MKaKIrOw>
    <xme:WVgXa5EL9xGVEpy-ba9PDklXl_A4AH59GrZNLWKGM9Itdu1TF9qABMsxvcgX2CWXA
    T7Thr5275CvGQNB9UfLZ4n0go2Jz047TsctGMR01MoIdsK-9vedduTM>
X-ME-Received: <xmr:WVgXa-goiTYk_Q6SslDvVj7XLmH8YJ2IIaDC5IN58xhmZNPaRatqSHlZ>
X-ME-Proxy-Cause: dmFkZTGULcWCmR4eoIHiKvd4uK1eLSMiO0q8yBMBBpPbbmaOPXZ3Fntdl3zjK7Ov0dB3+Y
    cnIs56Xe6yfpvHIwT9j24ci+Ar5IoFg91ABnSakCAlg2Oaema+KhhihpzepZCQhO2bR9sm
    eddmx+nCI0piNsH9wn6cGgO4FGhVBRkKZ89FzXok5OntgynJH1+TrNtBId3JEKQkNh5sOZ
    xOdJWBXzPUtwjfzdKFsDLbZqXN64OLAjy4Ug8OHEBWb9mruZTuFXhUg7z7OkXb+aHR517L
    F6twesfztDFqhKtdSDnLwdEboaPRYcXewNtwEWcmZofEXVPEpeL1fZZAoTzB/PDFCcukrC
    1KjgAH3uo1ZrnyAcql2eatufSJs2zktWMT5WhEWokzbR8AFi/1bdRoFn/Vu+L+JrLsTsCE
    vmUpOVoJTmzHtb+qRjWk5KA0XsNybziOvKZuiu+LGeqyIrjklX30gZCZAHM5fL4d+LnHky
    pj1uZA92I9eqWqDaPoCTAM2ZW3xkGnDr06a+PtcKjwEc/0st1UNqiRLPZ46o55CgmGNtct
    1EKyBdiAwBKjk5S0JW0nQS0niFPv8kaOi2r59yRcHUwhyXIXwe3iZOTiYk+YzVTOYF2Z7r
    bjA+EAoKuNobAcXJEC4wkaKjH6TN6Nb2cieGeEl1F2IdKeDKSkecmOgTvJcw
X-ME-Proxy: <xmx:WVgXa88j4YBMOLl9TMhAkebAEZKs7AtRLnlBGCWxlZ7-3fNUUKynOQ>
    <xmx:WVgXa9q2opSMRQQNHZHF4N_zbM8dffbNvwbFBlKCWF6wgXA_UgQCxg>
    <xmx:WVgXaz-iH7QdsqvjRXFGC_P5qjXHDGHQ4gVJgxgna6hLCKNV9QUDDg>
    <xmx:WVgXa5Vh5SwOthDdM7N0Vii3XTVMqqO2EzpXft84IrjMEKvewTwnug>
    <xmx:WVgXa203NlowznDQGEsUX2Xuquoher6i9cw0lSTTygn6re0Jetyx3M2k>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 20:07:36 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH 2/2] btrfs-progs: rescue: add new command write-data-checksum
Date: Mon,  7 Dec 2026 17:08:26 -0800
Message-ID: <7cfd875ec2a3aea39b833f53c7ad40cd23baafe7.1796692008.git.boris@bur.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796692008.git.boris@bur.io>
References: <cover.1796692008.git.boris@bur.io>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A data block whose checksum is missing or does not match fails every
read with EIO.  A missing checksum is reported as

  BTRFS warning (device dm-2): csum hole found for disk bytenr range [13697024, 13701120)

and a mismatch as

  BTRFS warning (device dm-2): csum failed root 5 ino 257 off 65536 csum 0x889febe1 expected csum 0x93413794 mirror 1

for which scrub gives the logical address:

  BTRFS warning (device dm-2): scrub: checksum error at logical 13697024 on dev /dev/mapper/tst-scr0, physical 13697024 root 5 inode 257 offset 65536 length 4096 links 1 (path: victim)

fix-data-checksum does a large scan of the csum tree looking for
mismatches, but it does not fix holes and cannot be used to efficiently
fix a single block the user knows they like the data of.

A user could also fix this by reading the data off the disk or with
btrfs restore then re-writing, but that is inefficient if the file is
heavily shared by reflinks or snapshots, in which case each file using
the extent would need to be re-written. This lets us fix it directly at
the extent's csum.

Add a rescue command that writes the checksum of one data block, given
by its logical address and computed from the data on disk: a missing
checksum is inserted and a mismatching one replaced. As the checksum
cannot pick a good copy, all mirrors of the block must match unless one
is selected with --mirror.

The command does not look at the files using the block, so it is up to
the caller not to give it data of NODATASUM files.

Signed-off-by: Boris Burkov <boris@bur.io>
---
 Documentation/btrfs-rescue.rst                |  22 ++
 Makefile                                      |   1 +
 cmds/rescue-write-data-checksum.c             | 216 ++++++++++++++++++
 cmds/rescue.c                                 |  55 +++++
 cmds/rescue.h                                 |   2 +
 .../077-rescue-write-data-checksum/test.sh    |  59 +++++
 6 files changed, 355 insertions(+)
 create mode 100644 cmds/rescue-write-data-checksum.c
 create mode 100755 tests/misc-tests/077-rescue-write-data-checksum/test.sh

diff --git a/Documentation/btrfs-rescue.rst b/Documentation/btrfs-rescue.rst
index 3da4459a9..e23bf9e47 100644
--- a/Documentation/btrfs-rescue.rst
+++ b/Documentation/btrfs-rescue.rst
@@ -83,6 +83,28 @@ fix-data-checksum <device>
 		The value must be >= 1, and if the corrupted block has fewer mirrors than
 		the value, the mirror number will be ``num % (num_mirrors + 1)``.
 
+write-data-checksum [options] <logical> <device>
+	Write the checksum of the data block at the logical address *logical*,
+	computed from the data currently on disk. A missing checksum is
+	inserted, an existing one that does not match the data is replaced.
+
+    The data is not verified in any way, whatever is on disk becomes valid.
+	The change applies to every file that shares the block. Unlike
+	*fix-data-checksum* the filesystem is not scanned.
+
+	.. warning::
+		The block is not checked against the files using it and must not
+		belong to a NODATASUM file. A checksum inserted there becomes
+		stale on the next write and is then reported by scrub.
+
+        ``Options``
+
+	-m|--mirror <num>
+		read the data from the given mirror.
+
+		If not specified, all mirrors of the block must have the same contents,
+		otherwise the command fails.
+
 .. _man-rescue-clear-ino-cache:
 
 clear-ino-cache <device>
diff --git a/Makefile b/Makefile
index 78c23ad3c..7d35054a3 100644
--- a/Makefile
+++ b/Makefile
@@ -258,6 +258,7 @@ cmds_objects = cmds/subvolume.o cmds/subvolume-list.o \
 	       cmds/quota.o cmds/qgroup.o cmds/replace.o check/main.o \
 	       cmds/restore.o cmds/rescue.o cmds/rescue-chunk-recover.o \
 	       cmds/rescue-super-recover.o cmds/rescue-fix-data-checksum.o \
+	       cmds/rescue-write-data-checksum.o \
 	       cmds/property.o cmds/filesystem-usage.o cmds/inspect-dump-tree.o \
 	       cmds/inspect-dump-super.o cmds/inspect-tree-stats.o cmds/filesystem-du.o \
 	       cmds/reflink.o \
diff --git a/cmds/rescue-write-data-checksum.c b/cmds/rescue-write-data-checksum.c
new file mode 100644
index 000000000..512386657
--- /dev/null
+++ b/cmds/rescue-write-data-checksum.c
@@ -0,0 +1,216 @@
+/*
+ * This program is free software; you can redistribute it and/or
+ * modify it under the terms of the GNU General Public
+ * License v2 as published by the Free Software Foundation.
+ *
+ * This program is distributed in the hope that it will be useful,
+ * but WITHOUT ANY WARRANTY; without even the implied warranty of
+ * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+ * General Public License for more details.
+ *
+ * You should have received a copy of the GNU General Public
+ * License along with this program; if not, write to the
+ * Free Software Foundation, Inc., 59 Temple Place - Suite 330,
+ * Boston, MA 021110-1307, USA.
+ */
+
+#include "kerncompat.h"
+#include "kernel-shared/disk-io.h"
+#include "kernel-shared/ctree.h"
+#include "kernel-shared/volumes.h"
+#include "kernel-shared/backref.h"
+#include "kernel-shared/transaction.h"
+#include "kernel-shared/file-item.h"
+#include "common/messages.h"
+#include "common/open-utils.h"
+#include "cmds/rescue.h"
+
+static bool is_data_block(struct btrfs_fs_info *fs_info, u64 logical)
+{
+	struct btrfs_path path = { 0 };
+	struct btrfs_key key;
+	u64 flags = 0;
+	int ret;
+
+	ret = extent_from_logical(fs_info, logical, &path, &key, &flags);
+	btrfs_release_path(&path);
+	return ret == 0 && (flags & BTRFS_EXTENT_FLAG_DATA);
+}
+
+/*
+ * Copy the checksum stored for the block at @logical to @csum.  Return -ENOENT
+ * if the block has none.
+ */
+static int get_block_csum(struct btrfs_fs_info *fs_info, u64 logical, u8 *csum)
+{
+	struct btrfs_root *csum_root = btrfs_csum_root(fs_info, logical);
+	struct btrfs_csum_item *citem;
+	struct btrfs_path path = { 0 };
+	int ret = 0;
+
+	citem = btrfs_lookup_csum(NULL, csum_root, &path, logical,
+				  BTRFS_EXTENT_CSUM_OBJECTID, fs_info->csum_type, 0);
+	if (IS_ERR(citem)) {
+		ret = PTR_ERR(citem);
+		/* The checksum item before @logical ends before it. */
+		if (ret == -EFBIG)
+			ret = -ENOENT;
+	} else {
+		read_extent_buffer(path.nodes[0], csum, (unsigned long)citem,
+				   fs_info->csum_size);
+	}
+	btrfs_release_path(&path);
+	return ret;
+}
+
+/*
+ * Read one block into @buf.  The checksum is about to be derived from the
+ * data, so it cannot pick the good copy: when @mirror is 0 all copies must be
+ * identical.
+ */
+static int read_block(struct btrfs_fs_info *fs_info, u64 logical,
+		      unsigned int mirror, u8 *buf)
+{
+	const u32 blocksize = fs_info->sectorsize;
+	const int num_mirrors = btrfs_num_copies(fs_info, logical, blocksize);
+	u64 read_len = blocksize;
+	u8 *mirror_buf;
+	int ret = 0;
+
+	if (mirror > num_mirrors) {
+		error("logical %llu has only %d mirrors, mirror %u requested",
+		      logical, num_mirrors, mirror);
+		return -EINVAL;
+	}
+
+	ret = read_data_from_disk(fs_info, buf, logical, &read_len,
+				  mirror ? mirror : 1);
+	if (ret < 0) {
+		errno = -ret;
+		error("failed to read logical %llu mirror %u: %m", logical,
+		      mirror ? mirror : 1);
+		return ret;
+	}
+	if (mirror || num_mirrors < 2)
+		return 0;
+
+	mirror_buf = malloc(blocksize);
+	if (!mirror_buf)
+		return -ENOMEM;
+	for (int cur = 2; cur <= num_mirrors; cur++) {
+		read_len = blocksize;
+		ret = read_data_from_disk(fs_info, mirror_buf, logical, &read_len,
+					  cur);
+		if (ret < 0) {
+			errno = -ret;
+			error("failed to read logical %llu mirror %d: %m",
+			      logical, cur);
+			break;
+		}
+		if (memcmp(buf, mirror_buf, blocksize) != 0) {
+			error(
+"logical %llu differs between mirror 1 and mirror %d, select one with --mirror",
+			      logical, cur);
+			ret = -EUCLEAN;
+			break;
+		}
+	}
+	free(mirror_buf);
+	return ret;
+}
+
+int btrfs_recover_write_data_checksum(const char *path, u64 logical,
+				      unsigned int mirror)
+{
+	struct btrfs_trans_handle *trans;
+	struct btrfs_fs_info *fs_info;
+	struct btrfs_root *csum_root;
+	struct open_ctree_args oca = { 0 };
+	u8 csum[BTRFS_CSUM_SIZE];
+	u8 old_csum[BTRFS_CSUM_SIZE];
+	u8 *buf = NULL;
+	bool has_csum;
+	int ret;
+
+	ret = check_mounted(path);
+	if (ret < 0) {
+		errno = -ret;
+		error("could not check mount status: %m");
+		return ret;
+	}
+	if (ret > 0) {
+		error("%s is currently mounted", path);
+		return -EBUSY;
+	}
+
+	oca.filename = path;
+	oca.flags = OPEN_CTREE_WRITES;
+	fs_info = open_ctree_fs_info(&oca);
+	if (!fs_info) {
+		error("failed to open btrfs at %s", path);
+		return -EIO;
+	}
+	if (!IS_ALIGNED(logical, fs_info->sectorsize)) {
+		error("logical %llu is not a multiple of the sector size %u",
+		      logical, fs_info->sectorsize);
+		ret = -EINVAL;
+		goto out;
+	}
+	if (!is_data_block(fs_info, logical)) {
+		error("logical %llu is not inside a data extent", logical);
+		ret = -ENOENT;
+		goto out;
+	}
+
+	ret = get_block_csum(fs_info, logical, old_csum);
+	if (ret < 0 && ret != -ENOENT) {
+		errno = -ret;
+		error("failed to look up checksum for logical %llu: %m", logical);
+		goto out;
+	}
+	has_csum = (ret == 0);
+
+	buf = malloc(fs_info->sectorsize);
+	if (!buf) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	ret = read_block(fs_info, logical, mirror, buf);
+	if (ret < 0)
+		goto out;
+	btrfs_csum_data(fs_info->csum_type, buf, csum, fs_info->sectorsize);
+	if (has_csum && memcmp(csum, old_csum, fs_info->csum_size) == 0) {
+		pr_verbose(LOG_DEFAULT, "logical %llu: checksum unchanged\n", logical);
+		ret = 0;
+		goto out;
+	}
+
+	csum_root = btrfs_csum_root(fs_info, logical);
+	trans = btrfs_start_transaction(csum_root, 1);
+	if (IS_ERR(trans)) {
+		ret = PTR_ERR(trans);
+		errno = -ret;
+		error_msg(ERROR_MSG_START_TRANS, "%m");
+		goto out;
+	}
+	ret = btrfs_csum_file_block(trans, logical, BTRFS_EXTENT_CSUM_OBJECTID,
+				    fs_info->csum_type, (char *)buf);
+	if (ret < 0) {
+		errno = -ret;
+		error("failed to write checksum for logical %llu: %m", logical);
+		btrfs_abort_transaction(trans, ret);
+		goto out;
+	}
+	ret = btrfs_commit_transaction(trans, csum_root);
+	if (ret < 0) {
+		errno = -ret;
+		error_msg(ERROR_MSG_COMMIT_TRANS, "%m");
+		goto out;
+	}
+	pr_verbose(LOG_DEFAULT, "logical %llu: checksum %s\n", logical,
+		   has_csum ? "replaced" : "inserted");
+out:
+	free(buf);
+	close_ctree_fs_info(fs_info);
+	return ret;
+}
diff --git a/cmds/rescue.c b/cmds/rescue.c
index a03b0bd53..fb5da307d 100644
--- a/cmds/rescue.c
+++ b/cmds/rescue.c
@@ -342,6 +342,60 @@ static int cmd_rescue_fix_data_checksum(const struct cmd_struct *cmd,
 }
 static DEFINE_SIMPLE_COMMAND(rescue_fix_data_checksum, "fix-data-checksum");
 
+static const char * const cmd_rescue_write_data_checksum_usage[] = {
+	"btrfs rescue write-data-checksum [options] <logical> <device>",
+	"Write the checksum of one data block, computed from the data on disk.",
+	"",
+	OPTLINE("-m, --mirror NUMBER", "read the data from this mirror (default: require all mirrors to match)"),
+	HELPINFO_INSERT_GLOBALS,
+	HELPINFO_INSERT_VERBOSE,
+	NULL
+};
+
+static int cmd_rescue_write_data_checksum(const struct cmd_struct *cmd,
+					  int argc, char **argv)
+{
+	unsigned int mirror = 0;
+	u64 logical;
+	int ret;
+
+	optind = 0;
+	while (1) {
+		int c;
+		static const struct option long_options [] = {
+			{"mirror", required_argument, NULL, 'm'},
+			{"NULL", 0, NULL, 0},
+		};
+
+		c = getopt_long(argc, argv, "m:", long_options, NULL);
+		if (c < 0)
+			break;
+		switch (c) {
+		case 'm':
+			mirror = arg_strtou64(optarg);
+			if (mirror == 0) {
+				error("invalid mirror number %u, must be >= 1", mirror);
+				return 1;
+			}
+			break;
+		default:
+			usage_unknown_option(cmd, argv);
+		}
+	}
+
+	if (check_argc_exact(argc - optind, 2))
+		return 1;
+
+	logical = arg_strtou64(argv[optind]);
+	ret = btrfs_recover_write_data_checksum(argv[optind + 1], logical, mirror);
+	if (ret < 0) {
+		errno = -ret;
+		error("failed to write data checksum: %m");
+	}
+	return !!ret;
+}
+static DEFINE_SIMPLE_COMMAND(rescue_write_data_checksum, "write-data-checksum");
+
 static const char * const cmd_rescue_create_control_device_usage[] = {
 	"btrfs rescue create-control-device",
 	"Create /dev/btrfs-control (see 'CONTROL DEVICE' in btrfs(5))",
@@ -611,6 +665,7 @@ static const struct cmd_group rescue_cmd_group = {
 		&cmd_struct_rescue_zero_log,
 		&cmd_struct_rescue_fix_device_size,
 		&cmd_struct_rescue_fix_data_checksum,
+		&cmd_struct_rescue_write_data_checksum,
 		&cmd_struct_rescue_create_control_device,
 		&cmd_struct_rescue_clear_ino_cache,
 		&cmd_struct_rescue_clear_space_cache,
diff --git a/cmds/rescue.h b/cmds/rescue.h
index c7691f11f..71739da56 100644
--- a/cmds/rescue.h
+++ b/cmds/rescue.h
@@ -31,5 +31,7 @@ int btrfs_recover_superblocks(const char *path, int yes);
 int btrfs_recover_chunk_tree(const char *path, int yes);
 int btrfs_recover_fix_data_checksum(const char *path, enum btrfs_fix_data_checksum_mode mode,
 				    unsigned int mirror);
+int btrfs_recover_write_data_checksum(const char *path, u64 logical,
+				      unsigned int mirror);
 
 #endif
diff --git a/tests/misc-tests/077-rescue-write-data-checksum/test.sh b/tests/misc-tests/077-rescue-write-data-checksum/test.sh
new file mode 100755
index 000000000..2997901e2
--- /dev/null
+++ b/tests/misc-tests/077-rescue-write-data-checksum/test.sh
@@ -0,0 +1,59 @@
+#!/bin/bash
+# Break the checksums of a file shared with a reflink in two ways, a deleted
+# checksum and data that no longer matches its checksum, then verify that
+# 'btrfs rescue write-data-checksum' makes both blocks readable again
+
+source "$TEST_TOP/common" || exit
+
+check_prereq mkfs.btrfs
+check_prereq btrfs
+check_prereq btrfs-corrupt-block
+check_global_prereq filefrag
+check_global_prereq md5sum
+
+setup_root_helper
+prepare_test_dev
+
+run_check_mkfs_test_dev
+run_check_mount_test_dev
+run_check $SUDO_HELPER dd if=/dev/urandom of="$TEST_MNT/file" bs=1M count=1 status=none
+# A later extent with checksums right after the damaged one
+run_check $SUDO_HELPER dd if=/dev/urandom of="$TEST_MNT/next" bs=1M count=1 status=none
+run_check $SUDO_HELPER sync
+run_check $SUDO_HELPER cp --reflink=always "$TEST_MNT/file" "$TEST_MNT/reflink"
+run_check $SUDO_HELPER sync
+logical=$(run_check_stdout $SUDO_HELPER filefrag -v "$TEST_MNT/file" |
+	  awk '$1 == "0:" { gsub(/\./, "", $4); print $4 * 4096 }')
+if [ -z "$logical" ]; then
+	_fail "cannot get the logical address of the file"
+fi
+missing=$(($logical + 65536))
+mismatch=$(($logical + 131072))
+run_check_umount_test_dev
+
+run_check $SUDO_HELPER "$TOP/btrfs-corrupt-block" -C "$missing" "$TEST_DEV"
+# Single device with single data profile, logical equals physical
+run_check $SUDO_HELPER dd if=/dev/zero of="$TEST_DEV" bs=4096 count=1 \
+	seek=$(($mismatch / 4096)) conv=notrunc status=none
+
+run_check_mount_test_dev
+run_mustfail "read of blocks with bad checksums succeeded" \
+	$SUDO_HELPER md5sum "$TEST_MNT/file"
+run_check_umount_test_dev
+
+run_mustfail "wrote a checksum for an unaligned logical address" \
+	$SUDO_HELPER "$TOP/btrfs" rescue write-data-checksum \
+	$(($missing + 1)) "$TEST_DEV"
+for logical in "$missing" "$mismatch"; do
+	run_check $SUDO_HELPER "$TOP/btrfs" rescue write-data-checksum \
+		"$logical" "$TEST_DEV"
+done
+run_check $SUDO_HELPER "$TOP/btrfs" check --check-data-csum "$TEST_DEV"
+
+run_check_mount_test_dev
+md5=$(run_check_stdout $SUDO_HELPER md5sum "$TEST_MNT/file" | cut -d' ' -f1)
+found=$(run_check_stdout $SUDO_HELPER md5sum "$TEST_MNT/reflink" | cut -d' ' -f1)
+if [ "$found" != "$md5" ]; then
+	_fail "reflink has md5 $found, file has $md5"
+fi
+run_check_umount_test_dev
-- 
2.56.0

