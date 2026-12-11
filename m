Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998972;
	b=485cZgfvU0AHXGxieKIpar98n2posiwnXfDo2gesPJUNtgaqpcOvAoSmBiE6jHqFaObm
	 xINQNCPjIjD9K9ltoHGZm5a1rECwvWJpsxReq/1UH6ZkeKV2uer4+sLfTXHhOpUWVgPvU
	 W1beCWXR7l1ksDCDD8yc5TI2CyBPmKMvVZyJ4jryfM8fjb57ln5PpWK5VrFKtu+IvnJkA
	 XS8vg5lcA2kmeL7h58Zedj2kzzzffOfz69GZzyb5EPVWxBEOlZ98uCkUNp1gkqqcU14ei
	 8IWHAI6bbXtmlZ/k277xg/Ddb+HWeFinQCN3nOmL///YegIesnfsc0n2Sk9Lzq45ZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998972;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QE1P1IZgeqB6vq8z/yr1EBfW9qZoFSPi5a+jJLU5xrE=;
	b=HHHknOTu5mqxDMvWMv2yvgUlUJ/vuI0wl8Kqd7v+jtprBhroFKD84ex+UEr3f0xSr/TC
	 RFi3uEqbSdpGBpwmD7XPMeYyUR59OKq+Z8x5SvQmJwYIeIpxCyXyk6MzxiwDf9rd+flLH
	 WjuE4fIq5CqKM/L0eLsc2MCVQcZ+SpeE1jswHD5afj1GSMMrS7nuD1JDco0dFNGYB1RGD
	 X4PeaOXhzIfZUqJSeAROXwRDS9VL3B+nQG0A2hWI2P/y1SwHrTGwwKnAJdjED3rol5xu8
	 /1KdnjpMSR2rTwU3OWUGSJ/Hfbksn3E02o7NG6Ijom7QQMwEyjRnUMer+0Biw7QjTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXwsQmom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AE7606A32E;
	Fri, 11 Dec 2026 14:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXwsQmom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AD691F0093B;
	Fri, 11 Dec 2026 14:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998972;
	bh=QE1P1IZgeqB6vq8z/yr1EBfW9qZoFSPi5a+jJLU5xrE=;
	h=From:Subject:Date:To:Cc;
	b=NXwsQmomeLw8za9eB4X6G3FbXGfX6jOiQ6rT0GyqZ0GHe+f7SY2dsP5IzJqGZKMov
	 aAVRrsLU09x92vtE/60YKGWRG5D7WYflvDsOEVDrTnhyZQMDdrlfkOrtp4UxoVDiAF
	 cbpetAAY60RzgfIJXYYliXf0A5Jurze34Y/56o4wP52YZH25/6z8PaMit5xdS++eq0
	 4kD4hU3i5uZWaadzAC2YvWeOxsNRcgrlsz2EWPVBtlNXv7+LdBgyXJemrL73XN+P/T
	 EdCoCsDEw6JIPe24Vx5xlX1IWzXSW2rrL4nsIfsIEKyWv5nYBi9X64D2vdBZHkikIn
	 ajSWqdS+cTC+Q==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/5] namespace: treat invalidated names like removed ones
Date: Fri, 11 Dec 2026 15:22:16 +0100
Message-Id: <20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw6DMAxF0a0gj2tEIuhvK6iDJJjifhIUh7QSY
 u8FOrxPT2cGocgkcC1miJRZOPg11KEANxh/J+RubdCVPiqtFH5CfOI7TD5himZE9tm8uDOJ8NI
 oVzdnV9uqgxUYI/X83fH29m+Z7INc2sTtYY0Q2mi8G7Yp94Knsil3HpblBzewAm6eAAAA
X-Change-ID: 20261211-work-mount-trap-invalidate-951c458c4b0d
To: linux-fsdevel@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3321; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SMJTmDSMeUD6l9F9i48V9Xy90blMZk+KCI8hgNNGIRI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrHAcu943D+neopvoF3yHBAkv8isnSCagnPPAYJ
 rNP8xSodBeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxwHLgAKCRCOsFbVPuyx
 LdScD/416Qq+WkugNUE5KiQ3hr5oQ3JTagJzFu/zRCIkglHxaPs6nF1O19ddcK+pno0poOzvhgH
 NFTZ10diGxj7CkGbALrot+H+LiR45T/4F2d745UMYuIf9XSZ6vm/wx6z0/aTbrsWAYgxXGyi/fu
 wKH2FOHL9mRt6ekmQrAVW9Tv2QkGhKadk2KxCBkXQwOmLp2XzrA249J4uo/vg1cbnGqTKeee9Q3
 4zP8oMN7c2uX8oIe/FMrkgJAdWkFviKC8qJfr2CvMN3sjIjIkVVxvyAVi53f/UqhTiY9MySucq/
 4nFQcNhUYt5xvlwJnAyikch1XA2TcfA19ZLgQB+z63p7cHVVzy4yV1YEQiVEgbiJ8BVjUU1xCUN
 +kcTaXYFp/aADUMRoDnCigguAAFGIaL49VfQqWSl8ShpDzPITuV7s5xmPiRi0wOhmqcxp6jocPX
 V8Ib71INqaem6/OxCvUz9K5B/4A9HrL1cMiLWEbXikf/g/TdsORJc3xsn54ViCgWNikOxMhrE4a
 AxEZez8EzPofO+OtyqYiVTy6yCKf3BlTZmTA4rCkfpfTXfUazu4JpfJSG1bAy0RDlnr5ONAlDRP
 S43ZkFqfULqfIymAbgw1mPECi1uxYas9FCPvg8oEPP4KnsolcTQmRBToaGppYCjr0TV/nnH0pZG
 +Jf12Ym2UxNCIqQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

DCACHE_UNCOVERED is only raised for a name if dont_mount() was called on
it before __detach_mounts() ran. But d_invalidate() gets to the name
first in a lot of cases: a failed ->d_revalidate() on a network
filesystem, FUSE_NOTIFY_DELETE, btrfs subvolume deletion, and debugfs,
tracefs and binfmt_misc removing their own files. Then a walk that found
the name before steps onto what the mounts covered. And a bind-mount of
the name shows what was mounted on its root for as long as it exists.

d_invalidate() can't tell a removed name from a stale one so I stopped
asking. Every name that is unhashed in __detach_mounts() is marked and
the mounts on the root of their parent stay. For a stale name we retry a
racing walk with LOOKUP_REVAL and a mount on the root of a bind-mount of
it stays now. Everything reached through the name goes as before.

I looked at a few other ways to do this:

(1) Mark every name but still get rid of everything on a stale one.
    That fixes the walks but the bind-mounts still show what was
    mounted on their root.

(2) Make filesystems call dont_mount() before d_invalidate() when they
    remove a name. That doesn't help when the server removed it and we
    only notice in ->d_revalidate(). And every new caller would have to
    remember to do it.

(3) Don't unmount anything in d_invalidate() at all. That changes what
    users of every network filesystem see when a mounted-on name goes
    stale and leaves mounts behind nobody can reach anymore. That's a
    lot bigger than this.

Two filesystem patches come first. fuse would otherwise fail
FUSE_NOTIFY_DELETE with -EBUSY for an entry that is the root of a
bind-mount with a mount on top. And btrfs lets a task with its current
working directory in a deleted subvolume look up the names below it
again. No mark helps with fresh lookups so btrfs refuses them now.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (5):
      btrfs: refuse lookups in a deleted subvolume
      fuse: drop the mountpoint check from FUSE_NOTIFY_DELETE
      namespace: treat an invalidated name like a removed one
      selftests/filesystems: test walks racing d_invalidate()
      selftests/filesystems: test mounts on names that a filesystem removes

 fs/btrfs/inode.c                                   |  12 +-
 fs/dcache.c                                        |   4 +-
 fs/fuse/dir.c                                      |   4 -
 fs/namei.c                                         |   4 +-
 fs/namespace.c                                     |  25 +-
 include/linux/dcache.h                             |   2 +-
 .../testing/selftests/filesystems/fuse/.gitignore  |   1 +
 tools/testing/selftests/filesystems/fuse/Makefile  |   2 +
 .../filesystems/fuse/invalidate_reval_test.c       | 690 +++++++++++++++++++++
 .../selftests/filesystems/mount_cycle/.gitignore   |   1 +
 .../selftests/filesystems/mount_cycle/Makefile     |   2 +-
 .../selftests/filesystems/mount_cycle/config       |   1 +
 .../filesystems/mount_cycle/fs_removal_test.c      | 479 ++++++++++++++
 13 files changed, 1209 insertions(+), 18 deletions(-)
---
base-commit: a0c7ec6d5a6c1543b624612592aa43e0fc5ad03d
change-id: 20261211-work-mount-trap-invalidate-951c458c4b0d

