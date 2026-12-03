Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316158;
	b=iEHAqViyunVZdG4akuidCYlsJdDBVvZHashlLFg+wMnohmiS3MJ3TLJwq4Cy8eLvmb0e
	 ZNbHWy61mpxcB6tuxZGqCvSQ1D6qveZEmNHTagg5FwwH+k8353YdQHVX6MJLKoRkz1zq+
	 GmYlXxBb3pkmLqkd6ofPfnMqrdjd6SeEMaunzD+neZBmxe+b7KtT4sUhWmjaw7vDKkK7A
	 yLYJhF4XRaywSksHqOW/Ytx7w2dZ25e/7M6ztRKYYKtJ/Ht4mNNziUX5EEmPQoTjpQj+z
	 FgNeHblYe8KQZTXd7UpnRzhmaw4INwsoewFpUQXmAzFDr4d8wCD22dT941Czm1UP1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316158;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lZMAoFX72wVINvrR+bqMZPtPYgYXlD8fVuRiaOaTPTA=;
	b=BpAzo8568qP0sMUR3nUMLzF0BUOnAmTs6ulRjOwhJeOAzQcrGI5bouuZoEGCxmja3cJA
	 S4+A1SkH9Q8W2kcDwTin5db08ylyJmakEhjfAfFrl52sLUuPDHpt6DahqbWoyZmJUo2da
	 6Fxsq/L00uIOE0HOK51sR2a819TZeZaojzyXcMhB7q9pc8Ns6jlRCgeGLtFaHz2VNNvYy
	 gcK9IDUqO8hKrgBj+JiGwieMM041y+ZZ2HuqdYNih+42qZ6g6ik+w4xxEBr1xvvBRqG87
	 B2xoWIU/vHjhOb2FoNwF5uFE7Y/fKXRHBqRMhWyeoqYX7Whhxzygahndd4bJxX0e2cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=sCByAaPg;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=eFay08TF;
	arc=none smtp.remote-ip=125.209.209.73
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3C6606A682
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 16:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3C6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=sCByAaPg;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=eFay08TF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316150;
	bh=Tk9/qWLq9XHznWYZG81tbngXwXtTThYH4PekTAHitLk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=sCByAaPg+rig97QrR+8j2WJQr598p42Ha7H8oWYVmgM55y4vktwTOvS+IPbZ/45bR
	 m/QWEptqj2hCrcNa00uuDKbtlSsfPH3iVkI+/JbF3ZGibuWJuyNDTcucGaSjga6Ez5
	 Qk+tnlGBHisN+gPXCc6Whn42IBpqnekQ97KS2/VCdbVrHneXHXZrRMLG2YrM95dFi2
	 Ce2VRB9KRKlvZ6/MnVPh4vgoSkSukUvsRZDlPrgyt1QjQdA396qeqdnbWZ3iBQE1/J
	 NcKoBsSClZgAVaUeeaC2PddzOBHkmAvN7s+dRkZeUwbngpbnHYrxSxBm2Weczb2n6A
	 Zt+18teksD1+A==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id i1UYt9OPQE28aCHaXd1UJg
  for <linux-btrfs@vger.kernel.org>;
  Thu, 03 Dec 2026 16:42:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316150; bh=Tk9/qWLq9XHznWYZG81tbngXwXtTThYH4PekTAHitLk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=eFay08TF+r8nzruOjQqW88rZrwzctbNdlbLeKeiW7ySUBEcU1UCEWkitm+PDxzfmg
	 eJEfehEU54/Yy0RDMUpYkguChhrBqgue6nsR32/pQf4cZ5vxY+5samI8/sp2yu5tnt
	 M06D1ydmvwEKrw1yc7oW98AEEq4BWEkthvGG9tiL1Zog9LhpTEmAIuSFeyT2m/k38R
	 Comkj5FdPZSH+I4Z/o5TTiYq9booVx5Hq/noplKmsV+eWfyTdgXA4ItO+kpZxC4Qg7
	 ZkO2SfeSdr16CgoP8rMddACec2CIEdu98CfhR+iNulSdTT40mqKy/delbVGvgFhp9x
	 JmI/4/IiG6ELA==
X-Session-ID: 37kYYpnHT4aDgqkHh2dO6g
X-Works-Send-Opt: w/KXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAFYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZY/KoMlFqJZ+HmmFxbq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 37kYYpnHT4aDgqkHh2dO6g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:42:30 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: avoid divide by zero in device replace status
Date: Fri,  4 Dec 2026 01:42:29 +0900
Message-ID: <179621415210.2663592.7568004661797615598@skku.edu>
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

btrfs_dev_replace_progress() divides cursor_left by total_bytes / 1000.
A corrupted device item can provide a nonzero total smaller than 1000, so
the inner division truncates the divisor to zero.

Calculate the ratio with mul_u64_u64_div_u64(), return zero for an empty
device, and clamp the reported progress to its documented maximum.

Fixes: 74b595fe672a ("btrfs: factor reading progress out of btrfs_dev_replace_status")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer mounts a crafted Btrfs filesystem whose replacement source
device reports fewer than 1000 bytes, then queries device-replacement
status. Mounting the image and issuing the ioctl require root in the
initial namespace.

The decoded trace is:

  Oops: divide error
  btrfs_dev_replace_status (include/linux/math64.h:83
                            fs/btrfs/dev-replace.c:1079
                            fs/btrfs/dev-replace.c:1064
                            fs/btrfs/dev-replace.c:1104)
  btrfs_ioctl (fs/btrfs/ioctl.c:3228 fs/btrfs/ioctl.c:5680)

The reproducer and patch were tested on v7.4-rc5. The patch was also
rebased onto Btrfs commit 14bf1d1d3641 and built there.

 fs/btrfs/dev-replace.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index bcc8f5713fd9..fa94b83a74a5 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -1063,6 +1063,7 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 static u64 btrfs_dev_replace_progress(struct btrfs_fs_info *fs_info)
 {
 	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
+	u64 total_bytes;
 	u64 ret = 0;
 
 	switch (dev_replace->replace_state) {
@@ -1075,9 +1076,12 @@ static u64 btrfs_dev_replace_progress(struct btrfs_fs_info *fs_info)
 		break;
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_STARTED:
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_SUSPENDED:
-		ret = div64_u64(dev_replace->cursor_left,
-				div_u64(btrfs_device_get_total_bytes(
-						dev_replace->srcdev), 1000));
+		total_bytes = btrfs_device_get_total_bytes(dev_replace->srcdev);
+		if (total_bytes) {
+			ret = mul_u64_u64_div_u64(dev_replace->cursor_left, 1000,
+						  total_bytes);
+			ret = min_t(u64, ret, 1000);
+		}
 		break;
 	}
 
