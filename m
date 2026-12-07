Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679486;
	b=uTq+K5Rb0ItgJCxOGct0wgKsc5ULEKcS2kBxJc2krJcW7TU4ySidWJ9uahDu/qIZ9MhH
	 aDXMm4LcGT+uweO6kTAP5j28YQg2Eno+qEE+GNWL2dx3mXNRHE7bcDvxZkkLJXBRf3wcX
	 ChxGsVhT+sP/MS0Jx+q3YylymwXxiR76GgS1yGzRnDU39znWb4BFcg71mdBdvI8NjLa8+
	 mBEuKtrWTPSxTuy4ZL961v45OMiXrtqe51q3gLd8CmwCpprHBQeoYzUb8Fgf/5TF1tynp
	 /wJCl0uT1adXoP2BkNsX7Ph6zpjp5iyvysTkTRoNhV6QLzucN1Av7nYq98CSjx7yF0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679486;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YyZ0rJhXpNs6BVnl+l6xrQ9HxN2igUL0GshuiFTt2oI=;
	b=Rsfg/tAsJbGgJ9NdszFib3krx37QGMhmu8PhbTWnbldDZWgux65plInAGrpJD2TyMXBp
	 pHov6b8/uI69GpLBEQh/vMJhr0CXd9FGV5SA2sia4RFnVoaNUjF4y2j5iK0GWi+wr7JMk
	 SqIc/um5Pe0+qHf50gXzyis1+bs+jkkVqKusVcB2uCs87960vZ7/le4uwXZMsu7aDA6kd
	 b1kVWEsek/Gu6RoB25CGbj2PUrmzNLTVdJesjw+Dio8Ohyo76Eia6lwm8hGqp/gAEJw1X
	 M/dIPlj/NY/ot8vhWP2qyHYoi+4EbaXGs33WL+GzkQmgvzA4oH7mPbyZnrM3bMf+GcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGdW51x+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307F0606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 21:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGdW51x+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796679486;
	b=p5ZyjvqdgtSv9WFD6xdd9Z+6YYGx5YyxtTx6oB/eFie75rbSYZdZkt7sRm+oLY9gkPgw
	 XrMo0pUoiYQ6UuzRdSQU9io9wlqlF2neUQV02WoJk2K2whFLV+gny14TTIC/3FzjcvHO1
	 Z3g86ASXJ8mXHcMGCNYNkLFxaaOHg0osBKEe6QVQakl8HWVg3rlsf/WwlMGSL/SWWY/ps
	 lKHKUQD8pshZKzI0gV8Uod2dtDgPmnVts/FIY10TVgoi8sie8hVvs0Z+xvHbLpEakzIev
	 L7KbeUYxsuaDNe1ENR66rwCdGZBvUMyVPVhtuYYYq2pU0s3bUL5ikD3ot02Zo7YqWag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796679486;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YyZ0rJhXpNs6BVnl+l6xrQ9HxN2igUL0GshuiFTt2oI=;
	b=DUsBdf9KnwB3Hdvrln4FH0YIxJZ+7jOyY8mQvePQr1zsEVjGpN9KC/ektExnyfnwmcR8
	 8QDzqMbsEg/HVMDi2MguXTqam0SrSc/OTSNgiCAxjS6Rqk5MgsYWCGI/g6JGvcCOSEiR8
	 JcbzcK8eGQgjLzQZvoIG31RpdR9jkZ7nCNJCx4Vdg7b2+VjWh0BRAg+38hgJjvukFcgf+
	 CUl59Ryj6msZrE80ghQLsJ2qQnjm1tA5fom7EfA+q1DUXMZ3CdXaogF/e1RwNRYyCIV3x
	 XuYI8iZWK4Vek2pcy8A8NVxWN+ZNq/woM1ykzSYh61vvuVGqgf5rL2H28R2HSdudd+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 94B781F00936;
	Mon,  7 Dec 2026 21:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679486;
	bh=YyZ0rJhXpNs6BVnl+l6xrQ9HxN2igUL0GshuiFTt2oI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RGdW51x+qPCpQGskwSbFzivjaTJKPxYMyEeHSzlt+0ibCChoJv7HDI2eFizX+NaAC
	 rRw07VATpu3MYHbqCkwTXBGA9kQeLvebnDDli7dD1bNMUyDToSM9KcJzPivnYZBzXO
	 jygzKcS+RA04J/JRGuMhbb0mm6TKEHSONIYjaeSdI3ZHn1FUbKvSA/0/R05Mlby/nQ
	 ltVjnx9La1leV6rGsQFKgP0JLJXJsylYcVhQ+lDqsrJpkQM1l6pC3r+ZTnlhxdNwhf
	 U80L7EW1lPJjV0PaHDGvpeHpOQNWEMnd2H5xnRLTssVrhMLT4JIEwlx5Ipp20xPrfT
	 V97LsNdfRrjPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 292C350F20;
	Mon,  7 Dec 2026 21:38:05 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 15:38:05 -0600
Subject: [PATCH] btrfs: scrub: reject a device without a bdev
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
Message-Id: <20261207-kbug-l1907-v1-1-4d7a6790a616@gmail.com>
X-B4-Tracking: v=1; b=H4sIADwnF2sC/yXMQQ5AMBSE4avIW2uijZC6ilhQg4cgrYpE3F2xm
 28x/0UOluGoiC6yONjxugTIOCIz1EsPwW0wqURlUiW5mBrfi1nqMKF1mgIm011L4bBZdHx+sbL
 67Xwzwuxvge77Aeu56wpuAAAA
X-Change-ID: 20261207-kbug-l1907-e9944eec69fd
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Arne Jansen <sensille@gmx.net>, 
 linux-btrfs@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796679485; l=1713;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=K+JgaQp0dbSyx9abHRbShUsSVnCSFL0L8NUD28a0G7c=;
 b=Cp2sK/BvyyfHlhI9QwZgOPUQrXk+9/ilfV/ZMi8U1cAPLuuRkwcLxkY3L9BjTOPGwKa5vFWl4
 VpSNuzU+qd4BCHrJmIfLpVejTVoTmVglxbzdtuuyih+4rLMBn5KyTsF
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

When a device missing at a degraded mount is rescanned,
device_list_add() clears BTRFS_DEV_STATE_MISSING but leaves
device->bdev NULL. btrfs_scrub_dev() only rejects MISSING devices and
skips the WRITEABLE check for read-only scrubs, so a read-only scrub
of that device reaches scrub_supers() and oopses on the NULL bdev.

Reject such a device with -ENODEV, as for a missing one.

Found by a static analysis tool.

Fixes: a2de733c78fa ("btrfs: scrub")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/btrfs/scrub.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/btrfs/scrub.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 17e7dad4a624..bc1fede5e16a 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -3150,8 +3150,8 @@ int btrfs_scrub_dev(struct btrfs_fs_info *fs_info, u64 devid, u64 start,
 
 	mutex_lock(&fs_info->fs_devices->device_list_mutex);
 	dev = btrfs_find_device(fs_info->fs_devices, &args);
-	if (!dev || (test_bit(BTRFS_DEV_STATE_MISSING, &dev->dev_state) &&
-		     !is_dev_replace)) {
+	if (!dev || ((test_bit(BTRFS_DEV_STATE_MISSING, &dev->dev_state) ||
+		      !dev->bdev) && !is_dev_replace)) {
 		mutex_unlock(&fs_info->fs_devices->device_list_mutex);
 		ret = -ENODEV;
 		goto out;

---
base-commit: 0c59b2952abe1ac9ca1a5112645445720df07e17
change-id: 20261207-kbug-l1907-e9944eec69fd

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


