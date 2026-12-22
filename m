Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899148;
	b=kNwp5pY6itRM0+HF3L0MahCCLhsYaWZc5DfKdffglNMp+BNhry9EirAzHxzil6C1smHr
	 XYzX8w5N9VU/zGoBQFacsmC0tb3YIdAUJOVi13vPqPrvVmFmaprPhPbgIBt1adFp710vo
	 EkTVhCxkMZWRtan0fTUWsRSEeGVAHMeQvhg9BeOTkgqExCATmEAsGExHy2knPgRiJtmAA
	 lLi5+M4G2HzeuhldzPBfLTaeYZyQak9Cf2bx7xWfWcRo6cX5Cx44Od1e6Ry/Z80Q7zMKX
	 6/6bCzu/3a+gpll86UYRmZncrZQwZ3Df5iOKkfY5ugek7PJdOdkzQuB075WnE2QGCow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899148;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Lgf+q8jqq3s9dnljsoDChbn1vAJEYaWwdDf1/ID2jZw=;
	b=x6rqhPpXDQq5G7b9XBXPTNGimGDTBQ48IsrWAEl5A1kqFKhOMAOx5cRD7yKTwHYWkyT6
	 NR1j3QKW221uYA5wI1pLcNy/nYtG7GZOmhItKbZc4/auXUddxH8cJ2V/u2Ku8C3feYV1F
	 5wT8Jv1McLKbqyjV5aFeBqMkQchgEpvg6Xek3Ot8yua5RfCbM7vOcJ34HHrIIzbZBMuq1
	 ZjJoE/2KTnK6zloAlwP8xMJbpgGXE0oMDbCygnBr3gUDMgLzdLqmqdprzzNdsNZHPB2PM
	 CYu1SXdholbEsykJV0O54vScy7Yu13eVVW2iDfufLVfsT5L1CIe6uboPKGMmEgOolnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXd6T6sk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE7D606A31A;
	Tue, 22 Dec 2026 00:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXd6T6sk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899148;
	b=nukMnmjApA/UFZO9gVmKqtXGRJysl2HopKPnKLg3mNVJRmuon3oqgv4ULUxL0Dt5KB4g
	 97QYXLCAVKbf37ynlOH82HAUbQZe2BVR1DQpZ9sQMUGXfI7JkL/RkSmb0fzbSZ5rdXLCJ
	 5UUi1/9Xnm6Stas3KzRhFcBy4b+E9jVRkRGutdwvbHmO10F/g8TtHhKMWQgC5C/WU2kOi
	 Hv+sNLklyI9goZHN4gAlxbQ8GKByiBtPwq0q2smFSQpZGPyPaSZYkj37NzjWmjYNHPJXS
	 jlcULqa2cpPtBaw8AvX3wlMdnnV00tVzFXoKQBx4SAapfFmNDMHotsuxB7x66by7JNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899148;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Lgf+q8jqq3s9dnljsoDChbn1vAJEYaWwdDf1/ID2jZw=;
	b=Sw9EobyyNzNJd4bm5ujRPS9DLoxOlrOAbFXNhO3w9y79pR7gZPFI0unP+lShEaZhvvjZ
	 HgN6zhsG9IgwKDJSVarXNUzteftwZKErsqS0tYK82YwYsSOo4xd3fNuob79p/+kMxRGQc
	 bthqcPQs+4y+F9vchZGmpBvbEKoiIYUhegFIqvTzSOAF+rImM9JxJ7f5gY7N2AmJT04v5
	 gGAwvSWbzH5GZSA+Mdlg1SzG/ZHWYB25rA9GXrnCrligIfu9yh5TjLejjNlKDCwmEM8Oo
	 MAyjAyuMYfGlJYsMw0d4ndDkNxyRs40voV/M53+EtcNNb37BuM5nyXPo3WKiCsFD90Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D275B1F000D9;
	Tue, 22 Dec 2026 00:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899148;
	bh=Lgf+q8jqq3s9dnljsoDChbn1vAJEYaWwdDf1/ID2jZw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YXd6T6skQQCrqyMq+Zbtb2nle1gWJuhR/whwq4PYjp40VdjHlKTz1timnhKJslu85
	 XZvPEQXkbDA8JQtBRidDIslw0IbeFktwoG96Evn2j1u8kQRDx71h3F1omONUfOvft1
	 L34vlPyP80lK2931yxoFYHPWnikUj+PTO3UJYMOY/Yz+K96LjC89vx4tQ3ojJD2tAC
	 FxYKZV8gm/2VBU6G60aAC5At3pEfZcPpyoIUkRQIw9y9eoi68d38W12IT9IpssBxea
	 cjWLAJAnph+9nkAqqTKHl1b4jaBFqKTetrEDqJlvHXGaX3h68D3I78wRsvnn4Tq7t2
	 fTa4JWqUEd3qA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62BC556538;
	Tue, 22 Dec 2026 00:25:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v8 0/6] btrfs: fix truncates that fail at the qgroup limit
Date: Tue, 22 Dec 2026 01:25:45 +0100
Message-Id: <20261222-btrfs-truncate-qgroup-v8-0-a7a07963701b@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwWrEIBQF0F8ZXNcSrSaxq/5H6cJnXiYWqunTh
 ClD/r06QyEMBLoRrtx3uFeWkDwm9nq6MsLVJx9DCf3TibnJhjNyP5TMZCNbIZuOQ6Yx8UxLcDY
 j/z5TXGbevwiB5VGDcqzczoSjv9zc9497Tgt8ossVqw2wCTmQDW6qX3d2jMQDXnItTD7lSD+3Z
 auq0N+I/mDEqnjD0QxGWMBOQv82U8wxPH8hqyNWvVOEPlJ0UUwjLWoJzhr5qLQ7RYojpS2KAjM
 oJYUYAR+V7l9KVxSNQmkDMJbuXtm27RcUYM68vwEAAA==
X-Change-ID: 20261207-btrfs-truncate-qgroup-8311e8314d4c
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2579;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=FZgrI/RdAJ5685daTZsrA5FeAkRDDAXy+lLyA3Q+vGU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw52brhUGvMv94LJjjfUP285qJes7tZ7OBoeOPclaG
 Lzi412pjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExEMZiR4eHb7fNM7kbOFH84
 c/Hn7ZFcl0K8G2c3Ts/qDN5XtFBoYhXD/8hValO8FKV+fN1TOf+esnzAou3bpnSVPpA93/x4x+t
 WewYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

A shrinking truncate that fails with -EDQUOT can leave file extent items
past the new size. A later write past EOF then over-counts nbytes, and
"btrfs check" reports "nbytes wrong". btrfs/232 failed 11 of 360 runs
because of it.

Patch 3 lets the truncate transactions use the global reserve, as unlink
does. Patches 1, 2 and 6 fix other steps that can still fail. Patches 4
and 5 handle a truncate that fails anyway: patch 4 drops the extents
it left past EOF when the file grows again, and patch 5 makes later
writes and fsyncs look for them.

In the fstests series, btrfs/368 tests patch 3 and btrfs/369 tests
patch 1. The other reproducers are in linux-ntfs [1],
tests/btrfs_truncate.sh.

[1] https://github.com/xerrni/linux-ntfs

---
Changes in v8:
- Patch 1: give the file its old size back only when no dirty data past
  the new size was dropped, since the old data on disk would show
  up in its place. Before dropping the folio at the new size, wait
  for one that a page pin dirtied. Do this for files without links too.
- Patch 4: when fallocate() grows the file, replace the part past EOF
  of an extent that crosses EOF, and check the inode update.
- New patch 5: appending to a file after a failed truncate could still
  give the wrong nbytes.
- New patch 6: the inode item kept the bytes of preallocated extents
  that a truncate deleted before it got to a compressed inline extent.
- Patches 2 and 3: no changes.
- Link to v7: https://patch.msgid.link/20261221-btrfs-truncate-qgroup-v7-0-5e1459bbf026@proton.me

---
Ernest Borowski (6):
      btrfs: keep the size when truncating a compressed inline extent fails
      btrfs: do not fail setattr at the qgroup limit after a size change
      btrfs: do not enforce qgroup limits on truncate transactions
      btrfs: drop extents left past EOF when a NO_HOLES file grows
      btrfs: remember when a failed truncate left extents past EOF
      btrfs: update the inode before truncating a compressed inline extent

 fs/btrfs/btrfs_inode.h      |  12 +++
 fs/btrfs/file.c             |  11 ++-
 fs/btrfs/free-space-cache.c |   2 +-
 fs/btrfs/inode-item.c       |   7 +-
 fs/btrfs/inode-item.h       |   6 +-
 fs/btrfs/inode.c            | 191 ++++++++++++++++++++++++++++++++++++--------
 fs/btrfs/tree-log.c         |   2 +-
 7 files changed, 192 insertions(+), 39 deletions(-)
---
base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
change-id: 20261207-btrfs-truncate-qgroup-8311e8314d4c

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


