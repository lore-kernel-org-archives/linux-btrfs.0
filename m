Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145120;
	b=i9edLl+5yjEIwDlfHH4+MqDsTeonzlfQPd0gZCCcWKFcv2sdBZeCtjmjUzdnvWiWBlh8
	 FhLdZNyQ7ruNSw6Y0e9Rhccj/v/JWosult7ySlsencvCFC2tOpCK4W/jjJI4hNiGeJPeC
	 Gua8btYLnET2MfHZKUyI+fj0JKOq2eBqLI8mOQ8tjPoqsotZnkLJdui8kFN98qXuc7FId
	 uH9YrMqTIINt8PxcAdHAPnn0rGSxcAFlroaPAphXji2hjAKR7Zl+97OPqBUbvXQMBuJFT
	 qA1nawaLTqSIV2mSRqPsClnOpSkZyc8R67skDRDYHjgTBnfKdUYkFUCzGsLxECVdyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m1ez6PEgWWVpCkswe/m7RWe3uZ/v6YigD7a15yulrg4=;
	b=SZLcbUygL/flCGYWYSZZlT6Y+fsywVwfV5LjDcYI3QWDxszo2Z6GDmJGcL0DUPpG0CBD
	 A3MnVseFrCu/w0GVtx0xcejw6GtT6DdZ7bg08w1W0EaZ73/cl7SP89KiVC7peXrYjGWMk
	 6G7VxCODYQ887sZdgzuaGZFMG0YgpjwggUHFUNU9RfXUG8FiNVVo5Vv7Vj28vRuswC9CD
	 QCj5AvlGgK2GHp9vqZNpql0npGQZTrtAF+U5+byh5NQjrbXk23ijwvf9bEqQM2DaBRun1
	 DIx19xDbD66BEfPaqqzKiDh54QNg69H75MYQwCEuEvcvntdvYaluKAPDJl0wtJsavRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmmSwPRM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B8D606A321;
	Thu, 24 Dec 2026 20:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmmSwPRM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247BA1F000DA;
	Thu, 24 Dec 2026 20:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798145119;
	bh=m1ez6PEgWWVpCkswe/m7RWe3uZ/v6YigD7a15yulrg4=;
	h=From:To:Cc:Subject:Date;
	b=OmmSwPRMrXSu6Mvr2osgmJBub9J2VSBo+jzTVYwfjQ61fZTdSOdsJu2X2mqiHDC6k
	 3xhQb+6qno6t+AAzcjEoik/2A0DjZ02igFotK5mCOXQaAUVIpFd35+4a+KgNIfomNz
	 g9fA3/Q0jEfebwpN8oWTuwy++qWHLzGTQrb/4W+9puqRQOkDq5Qko8qK9mmvMVmMDX
	 sckT8VozSD8iWMrfwAOq1+pKlJ7uE2wNeQfz+nbnrkS1Y209czG0JKxmIaLU+JZJv3
	 B2UELubpx4qdGJ/SZkcP7NxSXhOMXm2FKbVxVR5TJWK51G44BwvBgjv3reiiBNRPme
	 BAocvkhUiH9lg==
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs/162: mount the seeding devices read-only
Date: Fri, 25 Dec 2026 04:45:17 +0800
Message-ID: <20261224204517.1379368-1-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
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

The nested-seed test mounts the seeding devices (the seed and the
sprout turned into a seed by btrfstune -S 1) with a plain read-write
mount.  The kernel refuses to mount an all-seeding filesystem rw
(-EACCES when rw_devices == 0), and the test has been relying on
mount(8)'s implicit read-only fallback, which can race the udev
device re-probe right after btrfstune rewrites the superblock.  In
that window libmount retries the fallback with a stale guessed fstype,
so the mount fails with "wrong fs type, bad option, bad superblock"
and the test aborts.

A seeding device is read-only by definition; the nested-seed workflow
makes the filesystem writable with btrfs device add.  Mount the two
seeding devices explicitly with -t btrfs -o ro so the test does not
depend on mount(8)'s fallback chain or udev probing at all.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---
 tests/btrfs/162 | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

Hi,

I've verified 10/10 passes with `./check -i 10 btrfs/162` (vs 9/10
failures without the change).
Also, a fix for the underlying libmount bug has also been proposed to
util-linux:
  https://lore.kernel.org/util-linux/20261224201352.1370907-1-zlang@kernel.org/
Either way, mounting explicitly in btrfs/162 makes sense on its own
(the test targets nested seeding rather than mount(8)'s fallback,
and it avoids failures on older util-linux versions).

Thanks,
Zorro

diff --git a/tests/btrfs/162 b/tests/btrfs/162
index bb70789b..63e54065 100755
--- a/tests/btrfs/162
+++ b/tests/btrfs/162
@@ -39,7 +39,11 @@ create_seed()
 
 create_sprout_seed()
 {
-	run_check _mount $dev_seed $SCRATCH_MNT
+	# A seeding device is read-only by definition; mount it explicitly
+	# read-only rather than rely on mount(8)'s implicit read-only
+	# fallback, which can race the udev device re-probe right after
+	# btrfstune rewrites the superblock.
+	run_check _mount -t btrfs -o ro $dev_seed $SCRATCH_MNT
 	_btrfs device add -f $dev_sprout_seed $SCRATCH_MNT >>\
 		$seqres.full
 	_scratch_unmount
@@ -48,7 +52,7 @@ create_sprout_seed()
 
 create_next_sprout()
 {
-	run_check _mount $dev_sprout_seed $SCRATCH_MNT
+	run_check _mount -t btrfs -o ro $dev_sprout_seed $SCRATCH_MNT
 	_btrfs device add -f $dev_sprout $SCRATCH_MNT >>\
 		$seqres.full
 	_scratch_unmount
-- 
2.52.1

