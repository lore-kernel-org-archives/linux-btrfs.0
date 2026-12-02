Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248483;
	b=pPXRkv3r7FStGREMT8cyuKtNKgxU/A8+bYhvVkDpxXJ++lNz6rxDTgxLEi2hAc7+ui8A
	 ZNkYa0X8HP994RPSA9ofnjoBh+doU43Hzfxi5MuF2HrJ8MqxJUXDAZgbVyNlsIxMztjld
	 8hh3QvSFNu6T5zQ1VOhkTOg0zl123PeAGOawThii5ipyt4RQl1nYLwPXvU4OfCrx9U+En
	 So5Qi9Z4iEioK7jPjtPHJwTnOTBSGOl3x9YtskkqblbcD9U0qD499d8pjwqqkqmG0Lqzb
	 /nQFJvTm//u2Jy5Tj22wZmP93dSdIptIBQc7sX6aZlbZBeqoOPhw3ZpyPLmFELrMOeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dTktzK+/89hWuiGz0KCJZyfoeRHNN420Otm5sYHG4P8=;
	b=3Q7WrFuCxK3QmKM1FeyKzeQqlrICHuQFw/tXk4/4WsfWmeJYCNJosj/F+kmYsHzbPgMp
	 V9rmDXX3eFDcj/pJMZwS/4N6C/oVpWZoI2C/BIsGnSf9Dh0NH8dYEPpSJ2hb9EFWKByzZ
	 GOcDbEkYGy7Dei5r9MAGhrr093ewAC5sBe623q4hVOT+ANhLTYt4pnCkId9Ekr4PMspZx
	 YwTHf/9Uxlh18beUWZoxE1zhBhzckYyBe3ziC1+fTFZDW6IdRltsz3xwM8tv+Tx6JWo7v
	 ewi0Vl12SmuSS7s4I1TGEols4N3kLGt1Lq1W6hWaHdKOaaVXmc5sRsfalndsSI0dsxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBsKFbTN;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A5C606A335
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 21:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A5C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBsKFbTN
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b467581b98so126155305e9.0
        for <linux-btrfs@vger.kernel.org>; Wed, 02 Dec 2026 13:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248481; x=1796853281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTktzK+/89hWuiGz0KCJZyfoeRHNN420Otm5sYHG4P8=;
        b=MBsKFbTNrgyPs05PQYTSLQq/+aWsh2uzIWf8Gx9Mqh0pqps8Y5H2GQ+EvkIXmY2jQC
         zITVvNk650NwJL2+xGMSlG97hlbpqaOshIt+w68WIEz2MpKFG5DPehTQKUVZY+dWxr6q
         6f3ZyBPpZaQRC2Xc7CW/GBHweIturxlWtqo73xGRF6gOvZqFryMgAyKExxxBXzWspWyo
         xk1oVPo4HcHBUAayMbV1SVtsLhnyWxiMPWaCM4GyYzIfXbyzchJ/UlBb+66bicLVQem/
         XmLFd3XEm/HV53Ww3jVK2AI8GGh727oYzE0AUHCuggmjNuw/vRoXWeZ4L95+xtYyOoq8
         7tTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248481; x=1796853281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTktzK+/89hWuiGz0KCJZyfoeRHNN420Otm5sYHG4P8=;
        b=KCxAWU9S1ywyolniL5XbzINCjiDu0bFiqvyNn3e+4bnSZXIxkgCN3999F846d9gNRb
         9LFl97IbhDlZmzY8oR6kXZZtlJccGU/lkKQZefKE5O0J9JvtAG7az4sH+BO5Npv/9/xX
         +hMnR6z4UGl4rWXsuOVOt0XGLJB9bJw4cHf77mExCdBqyAP0csPkGmBfj/CgIjGLhWn5
         zZl8V/A8hqpQn6hWwTaF+aYQ2+d9/8oCwt5/hw/UdRwpD0ed9ZDz98AHRP4Lj1B+J5rM
         +9izOVYRnQJp9zsIsfGFkcfOLANJryPGNfPDOuJJHwJ9mGB78AkonQ48yF1mFy21gbTk
         lK9Q==
X-Forwarded-Encrypted: i=1; AL+hErGaLboNg4lvRa2nvbTf+X/DmUVWhvpP5DhZ97U5nqCejCI0x35JISOYlzP/Z/uc2GJx4T+i8qAwRUYTKQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9gMba9y8JlXq9wald/WKWp98Ff88lpLVuZBc3boji1esLAnm+l
	RQp4yGGsGekyurw6emG03j9ft+46XE1Ze4h1DnjN3xumyvYFXfJUmahH
X-Gm-Gg: AZFdTZfz/rci0xPN7eHeBgFQoYj1bOHMmQg4VtTtpgbRShhfA49ajQtBc9vCPmAKUGD
	bf62MHDl6AB/Q73EqdUK3JOOpkdpmJVN6OQzsxpb0VZjEmDrhNVnN+iiRStVpZwCVV8WtlYvFAT
	KM+HnAlLrgfGuNulwH/o6O2qolDzEeIw9euJQCBjC0gkLSfg9AW0hl7lYuNhl55lwnXsUQFD19x
	QjEVn8HkhK2O839QmSWpBGYm/8nVZA3Yw6nr4zWTZNUs7TD9Thc7l4jveuNXIl8wPrVs/Ktfay3
	BxeEBJppjhZtKCS0rxgK3UKIpFO22XUhrszk/PTI1e4GC+tb0sC3EsMrwXJ+KtBF5M9fsSYpKhF
	iK1gUXZKmxsqnmtvmsah6lZC/CfKJNebs3e/tprPvoaEziPImlo3HysUiAdNNrsUvjlmIzOh/Kh
	Thcqe166lF9ZT2+NUjfiXZmJgR3pHzj8y+lAFBZ3h9H6lyf5Bp165U9kIQVYl5VFibQw3yH/9RL
	P0RyNyqqRF3llM+6Jks5fOL2ieLk4Eq8fO3ReK++JWZV57cfgUFyLDxACS3TlrMFt2/n64gDpEV
	UYsRUGET/mUlPjB4rId6QMqH
X-Received: by 2002:a05:600d:4:b0:4bb:abe2:bbd4 with SMTP id 5b1f17b1804b1-4bbabe2bcfdmr400473925e9.19.1796248480844;
        Wed, 02 Dec 2026 13:54:40 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:40 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
Date: Wed,  2 Dec 2026 22:54:20 +0100
Message-ID: <20261202215427.798262-1-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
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

This is a follow up patch series stemmed from [1] and [2], splitting the
_mask change for the fileattr API into its own separate patch series.

The series extends the fileattr API with xflags masks by introducing:
- fa_xflags_{rw,ro}_mask fields to struct file_attr
- fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_masks
  selectors to struct file_kattr
- AT_FILEATTR_MASKS at_flag for file_[gs]etattr()

These masks have the following semantics:
- rw_mask:
  * for filesystems: advertise which xflags they support changing
  * for userspace: specify which xflags it wants to modify
- ro_mask:
  * for filesystems: advertise which xflags they support only reading
  * for userspace: ignored

This allows userspace to not have to do a RMW cycle when using the
file_[gs]etattr() syscalls, avoiding possible race conditions and
simplifying their usage.

The series also introduces the missing FS_XFLAG_PROJID flag so that
programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
FSX_FILEATTR_MASK group of xflags that will be used moving forward for
any new xflag (like the one proposed in [2]).

In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
converted to the new mask API as an example. Old programs will also get
these new flags, which should be fine since xflags were made to be
expandable.

Documentation/filesystems/fileattr.rst explains how this API can be used
by both userspace and filesystems along with the various semantics (it
doesn't go into *too much* detail though, since that would mean writing
the code itself). The rendered page can be found at [4].

The series has been tested with custom xfstests [3] (generic/816-835,
xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
quotas and extent size hints), Btrfs, and F2FS.
Note: these tests were written by gemini and not manually checked,
before sending them upstream (if needed) I'll have to review/rewrite
them manually.

IMPORTANT NOTE: there are quite a few bugs with overlayfs
(generic/832-835 above) when using a masks filesystem, I haven't
investigated them deeply yet since I would first need to understand a
lot more how overlayfs works, but the robot's report is in [5].
A few of them can be fixed with the robot-proposed simple diff at [10],
but I haven't investigated much why it works (as I also don't really
understand well how overlayfs works yet).

To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
antigravity-cli to audit the code, find edge-cases, propose possible
fixes, develop and run the tests above and help with
comments/language/style.

Thanks,
koraynilay

v4 changes:
- add patch 2/7 to shorten internal xflag macro names (FSX_*) and document
  FSX_COMMON / FSX_RDONLY_MASK;
- split ntfs conversion into flags->xflags (5/7) and masks support (6/7);
- add use_masks and get_only_masks selectors to struct file_kattr, and clamp
  FS_IOC_SETFLAGS in fileattr_set_convert() (as discussed in [9]);
- rename fileattr_set_{rmw_to_mask,mask_to_rmw}() to
  fileattr_set_{to,from}_masks();
- reject rw_mask == 0 and clearing value attributes with non-zero values
  with -EINVAL;
- add FSX_FSXATTR_SET_MASK and clamp unmasked new_xflags in
  fileattr_set_from_masks();
- add fileattr_has_invalid_fsx_masks() and use it in ntfs_fileattr_set();
- update docs per v3 review (focus on internals, reference man-pages,
  VER0/VER1 phrasing);
- dropped all Assisted-by tags and add LLM-usage explanation above.

v3 changes:
- refactor the big if/else in vfs_fileattr_set() to a
  fileattr_set_convert() helper and simplify (hopefully?) its code;
- drop fscrypt flags -> xflags patch and just use xflags_to_flags() in
  vfs;
- add FS_XFLAG_COMPR/ENCRYPT in a separate patch instead of in the ntfs
  one ([6]);
- move FILE_ATTR_SIZE_VER* variables from the uapi header to the
  internal header ([7]);
- rename AT_FILE_ATTR_MASKS to AT_FILEATTR_MASKS ([8]);
- change "legacy" references to "rmw" references in both comments and
  helper names ([8]);
- add docs.

v2 changes:
- make fa_xflags_{rw,ro}_mask in struct file_attr __u64;
- add AT_FILE_ATTR_MASKS to opt in to mask semantics instead of needing
  unreliable heuristics on usize and mask values;
- reject intermediate sizes between VER0 and VER1;
- reject non-zero masks on SET without AT_FILE_ATTR_MASKS;
- add patch 2/4 for fscrypt_prepare_setflags;
- add xflags_to_flags() / flags_to_xflags() and
  fileattr_set_{legacy_to_mask,mask_to_legacy}() to translate between
  legacy RMW callers/filesystems and _mask callers/filesystems;
- clamp fa->fsx_xflags to rw_user_mask in file_attr_to_fileattr();
- update fileattr_set_prepare() to validate capabilities and projid
  changes against rw_user_mask / xflags;
- move the rw_mask == 0 early-return no-op from file_setattr() into
  vfs_fileattr_set();
- put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
  in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
- update ntfs_fileattr_set() to apply only bits selected in
  fsx_xflags_rw_mask;

[1]: https://lore.kernel.org/CAOQ4uxg8aVcWyNiFDk8djdn-M3xJcu_7-kRxVq9jjFsbcGp1ew@mail.gmail.com/
[2]: https://lore.kernel.org/CAOQ4uxjVQ9cjV=_jBjQtNg9zCuWUEJT9KNYMKV+1jwBkHen5OA@mail.gmail.com/
[3]: https://github.com/koraynilay/xfstests/tree/patches-in-queue
[4]: https://koraynilay.neocities.org/vfs-masks/fileattr
[5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
[6]: https://lore.kernel.org/CAOQ4uxgJjy3TaORBkMOdef-JvzX2uA5K2sbMDEcLqmpkedsESw@mail.gmail.com/
[7]: https://lore.kernel.org/CAOQ4uxi6oyFj_A9nPbgGeSufGo11L2N=QxLi2DW=ZKy25YQ5Tw@mail.gmail.com/
[8]: https://lore.kernel.org/CAOQ4uxhA+93bo5WseLxe7cAvJHJ8eQodoQHLwh=iToyEVkeXEA@mail.gmail.com/
[9]: https://lore.kernel.org/DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com/
[10]:
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 92df4f5c071e..8d4753fd2d92 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -747,6 +747,9 @@ int ovl_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		err = ovl_real_fileattr_get(&realpath, fa);
 	ovl_fileattr_prot_flags(inode, fa);
 
+	if (!err && fa->has_masks)
+		fa->get_only_masks = true;
+
 	return err;
 }
 

koraynilay (7):
  fs: use goto out on error in vfs_fileattr_set()
  fs: rename FS_XFLAGS_MASK and shorten other internal macro names
  fs: add xflags masks to fileattr API
  fs: advertise COMPR/ENCRYPT xflags in file_getattr()
  ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
  ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
  docs: add fileattr API documentation

 Documentation/filesystems/fileattr.rst | 469 +++++++++++++++++++++++++
 Documentation/filesystems/index.rst    |   1 +
 Documentation/filesystems/vfs.rst      |  19 +-
 fs/file_attr.c                         | 404 ++++++++++++++++++---
 fs/ntfs/file.c                         |  98 +++---
 fs/overlayfs/copy_up.c                 |   2 +-
 fs/overlayfs/inode.c                   |   2 +-
 include/linux/fileattr.h               |  95 ++++-
 include/uapi/linux/fcntl.h             |   6 +
 include/uapi/linux/fs.h                |  38 +-
 10 files changed, 1010 insertions(+), 124 deletions(-)
 create mode 100644 Documentation/filesystems/fileattr.rst


base-commit: d8d9179592a52044a52591b31b914cfc0edbf36d
-- 
2.56.0

