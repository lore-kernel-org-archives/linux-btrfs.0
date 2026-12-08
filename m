Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693270;
	b=y+9nHGfV9fHfXGM9tto1ZkY/wjiNwsrz/BLg6RLWHtjTLGXF3TusKL/k2fTxrmb28Kye
	 g1winSDQrKa/o0fuUgyRQDjXBjtPyyK9qTlhkKaS8YDgv9d9VaRN1W/SoewrmJN4O6iwS
	 /GG8s3i9KZq+DxNCXef2wecRCZGzVMzpu1OFLDmmrzVeLNICSSdWMrc5XRGjxE98ZehDG
	 2OXc9xjfVj+dlD2jooJHccr33H7o2TRjXe9LOUcyi1d6ldr7q9Wl/gpjcASiXtQTFClLo
	 R17/Pl6WQOwjQFJmBm1DzG5x9H35PR5t/g/kZopjw1X3rfIfLJIr+ag+cZ9tfvCKzpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693270;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MMKShi6zXCCqAPphOm0K3RZrXAnm0IMzi+4pgsS6524=;
	b=m3iwH1xUA3lA+/kma7KJfE/0lX4WjqEqXZ18tzNrSsU9D+YkgFCllq7dvDj7j/CoqL5n
	 Pumb8cUUZ3bB/gTH+gSkaK3QuSVtVsPXLP/fOkIbbepaSF/W+xsCWlnBq5/j2GzdTmEmt
	 EDOWnZIO+Zo6Zx3tt2zme0EOSFYcUFTIxPcGv3EkSsyPyfAWwXkRI4tN0Pw0zRk4j0Xx+
	 ZXI0MQRtZQkJKIilTjKaX12UFM6FHClWAKaHXArd+LG/mKG4n9Uqg805e8qntSK3rtm0E
	 AaM7qa61pVtAbokFmeGDyZ8EsewwamB3cgt8B9d1rri3Zf+I049Vx3ce6IfZKFsTuSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbs8lA+P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D3B606A32D;
	Tue,  8 Dec 2026 01:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbs8lA+P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693270;
	b=x9oz5V1GrejeC+Hh9fbsl975Opm1zBaoAP8af7rBziuvINHUTg69ngLO5CnLYiAUzcjU
	 WxurTVd09ojXHWqiRaMZ60UH2uqfarYypo0MI2Ru5HcaZrdwgOZfyURbY11uJwz5GS1Ln
	 w5fAM58vjRqD+aGcHqUMIx3SAue1+SfqczbcVU3sfBgWmT9SNH1Dn1vVvDUew4dCnC6Ki
	 s+J72R+ZkEBLK6nAnHykvZG0AwRldt+IbT3TGE4ggZX1wpYD7nEcWyYOwxoCQe1LD1aME
	 sRo54Gb0q79vGG09AS9GpBb0n7YmFReHWQmPZkfrXTf6uQpglmteHLD8iePZwQJ+7kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693270;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MMKShi6zXCCqAPphOm0K3RZrXAnm0IMzi+4pgsS6524=;
	b=YZjc68fMakZ4byHQRKbCIfNLKfU3RYKNbSmqp8IAaq598s06w1COxc4bWUirbA1YH9QE
	 LzyBAdkaoIXDq0aNOlXQbiAttu+dqo+9Nur1uZud5aMViWjQ/P0rb2inWU4/dOE8PC9dR
	 yqJSYrEInk8UssJJ/AMdjjF80mc5iqi/p/mGqi33/E/DsM/mLjuSehhFlxiLd78HMGUKY
	 E9BcfokxBjG+cm6CRsU6EIsfGya8FfIzEBuAIpRsieSxMZTklVD3FXYOHbarr6Njks11R
	 pjQfb5x1iDKHWfD+4zStSTtrAI28ImBtYWn/VDu8EvRD8aUueHR97LXWqaKIK0A1hOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD0581F0092B;
	Tue,  8 Dec 2026 01:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693270;
	bh=MMKShi6zXCCqAPphOm0K3RZrXAnm0IMzi+4pgsS6524=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bbs8lA+P5zA3xP+X5VCxoEgqlPe39QZ6d1h5as8Y6M0Xj1Ko+nFRVXzKsizX3tgOr
	 OocL0BAq1N/b6BkszcA/3zEDOIe/tfC+l1eECTC6kOVU6RUWgasM56k/rKFhXKGY6E
	 e76fp64Z9IgXfIYNwtikdUTz9E0qEeTDmUXhxtchP3hHClE7Y8oKX2hLh/81eWb51p
	 GewgVxFnSQJ6vQtbCClObx7T6auEjJUuVCKd+RbPjj859xW1nsKq/AZNDznjaxCBgb
	 XPNz2z1otHR0UaI1uYtVwZVijLbstzZuUnt3OsP62Hjznx7KtION8K85p8IS2lq8O5
	 eaDpHOf3bkN0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 611A151034;
	Tue,  8 Dec 2026 01:27:49 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v4 0/3] btrfs: fix truncates that fail at the qgroup limit
Date: Tue, 08 Dec 2026 02:27:47 +0100
Message-Id: <20261208-btrfs-truncate-qgroup-v4-0-e9d91abe72b8@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrDIBBEfyXsuQsxlbb0V0oPatbEHjTd1RAI+
 fdqcxl4w8zbQYgDCTy7HZjWICHFCvrSgZtNnAjDWBmGfripob+jzewFM5foTCb8TpzKgo+rUlR
 Dj9pB/S5MPmx/7+t9shT7IZebrC2sEULLJrq5VafWJ8ZIW4bj+AEJg0uTmgAAAA==
X-Change-ID: 20261207-btrfs-truncate-qgroup-8311e8314d4c
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2656;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=hBNVhn7BBN/d+PNJOfswrRcxYFSimw52fA3ynsO39WA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzxWJFlRvqc0U1nqz4UV816W69YF/rO90t73jeJj9vk/
 +vlCup2lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCInZjAynHJvnPU/JH2O1Pu3
 L1N+yu35eydj6o6fUWfDF7UJFCzfF8/wT1PvTph6csL7DPUPl1JZVK/w7Vt/65+PhKq3X/qBQmU
 NfgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

A shrinking truncate at the qgroup limit can fail with -EDQUOT after
the ordered extents it waited for have lowered disk_i_size.  The file
extent items past the new size then stay, a later write past EOF
over-counts nbytes, and "btrfs check" reports "nbytes wrong".
btrfs/232 failed 11 of 360 runs because of it.

Patch 3 lets the truncate transactions fall back to the global reserve,
as unlink does. With patch 3, two other steps of a truncate at the
limit can still fail with -EDQUOT, and the first two patches handle
them. btrfs_truncate_block() can fail on a compressed inline extent,
and the file then keeps the new size with the old data past it. Patch
1 keeps the old size instead. The inode update in btrfs_setattr() after
the size change can fail too. The truncate then returns an error
although it has completed, and the setuid and setgid bits are cleared
only in memory. Patch 2 lets that update use the global reserve as
well. It also skips the ACL update after a truncate. That update can
fail in the same way, and it is not needed, because the ACL does not
hold the setuid and setgid bits.

Patch 3 was patch 2 of v3 of "btrfs: fix two nbytes over-counts, do not
split COW direct writes".  The three patches of that series fix
unrelated bugs, so v4 sends them as separate submissions.

The fstests series sent after this one adds btrfs/368 for patch 3 and
btrfs/369 for patch 1.

---
Changes in v4:
- New patch 1: keep the old size when truncating a compressed inline
  extent fails.  With patch 3 applied, a truncate at the qgroup limit
  can hit that bug.
- New patch 2: do not fail the inode update in btrfs_setattr() at the
  qgroup limit after a size change, and skip the ACL update after a
  truncate.  With patch 3 applied, a truncate at the limit could return
  -EDQUOT after it had completed.
- Sent apart from the other two patches of v3.
- Rebased onto for-next c1cd84c09d57.
- Link to v3: https://patch.msgid.link/20261206-btrfs-cow-dio-extent-split-v3-2-cb9e447989c9@proton.me

---
Ernest Borowski (3):
      btrfs: keep the size when truncating a compressed inline extent fails
      btrfs: do not fail setattr at the qgroup limit after a size change
      btrfs: do not enforce qgroup limits on truncate transactions

 fs/btrfs/inode-item.c | 11 +++++++++--
 fs/btrfs/inode.c      | 53 +++++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 52 insertions(+), 12 deletions(-)
---
base-commit: c1cd84c09d572ac1c202d1b196c48bc7b1b5ca9f
change-id: 20261207-btrfs-truncate-qgroup-8311e8314d4c

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


