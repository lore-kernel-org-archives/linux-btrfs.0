Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366360;
	b=ZxIKbntR/zjlaYCwCju5TtLCQata+Q0F44JUaDdOJ7oAGUnsEWgy/FRlgRpHvZwXmVtI
	 ixr3W2Faxzep+Y77deVI9rTiyjpBCd7yAVK9l04vWS5FD7EXcf6K4kUFTUbN+HkYOjGhT
	 X4oDDmQHF1lhYxdHcryxSJljJermBC2qaoWlxdN9MrWPK8nZBTGp7zbkfrfjk305SFNRa
	 Ct5LRA4DLmu0Oq20rh+YljAINTB1j4jPDRH5FGnzKIMrp1XONKWTldNszf95cuNOwYNP6
	 zkNJlafc2fTCk6LU3n8VmwKeiU4QSe0aVBRfOurDNMrVDR03hnI+bpQ334B6PUkfGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366360;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DJKZ6Rk+HH+jaLXAclbkpqvdznUOVCbkEhCR0ksvIq0=;
	b=zyeoP+qlR73r5bRGPB0E65gmtG259in4426jDpXba9bFw48a3E3Cu5URffpZ7v+Qyt4a
	 Sj8lMNGIMjheir92cBlrMD4W0AaEZuCnVEoSTbMGCUZmm5GSXq83FmJln9EEpPjDQdjVc
	 PX1rHDxvL3bw78HP684xJYJh7t7tikKWklYzf1UsdRJs4ZAji6zf9204qIssP3FjOKFSN
	 NrYNU7NWHBCUh7Kq2f10/Wati+e3rWCz2HLzN5eKP9OA0BjfM+76nSDsqFcS+O5uu8jqb
	 RtYC0uxYg+6jXsnj5EwUEq0Flx3QOjKKye4GHSyGS4eJNrX6m80ICZXzcQqYNUrD25w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=NRSZzUkC;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=muhikj9s;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8655606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 06:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8655606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=NRSZzUkC;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=muhikj9s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366358;
	bh=1v6HxidBEktB+U7qETUKSWFpkYpWOHq8ARbUngybMc4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=NRSZzUkCpzxUnwVnQdNKEDQ6v8Cl2i02HwaTXSjmHFn2pEu+wJs4ZzrhVg7VNDVoq
	 Z/aQkjHgYRhpkVBu3IgA1qtGPFbbR/tBWV4oNB/zKK7YKsPLnWZfmO5YKo9MuZ9oZj
	 lpT7i/XAqvN1ymnYo4+Ic2VjOuibshVfBPSlKH07Pd6p6gTO9WfcP/tYpqqLU8O6Ku
	 l5WlfL8EVfK+/kZlqqa61xrWPhAhK0u6abLQGEaY2kS+T3jPtbW4F8170UyyoNrWii
	 rkwhKmk14hu6nwaBehuEESbrodAHdE2shx5Ajt0CmiP/VpA9SCHMgECX+aqdrvu77l
	 xJiUAOH/3Aa0Q==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id ni+7woTHTWeyGP5px+ph8w
  for <linux-btrfs@vger.kernel.org>;
  Fri, 04 Dec 2026 06:39:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366358; bh=1v6HxidBEktB+U7qETUKSWFpkYpWOHq8ARbUngybMc4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=muhikj9s4klNNigq/JLpgOH2o7+nD6aOyPJmweKK/g+IAp4jT3vVowA9ZrXVok2zM
	 kcnpUajdihFTlJ2BJ0KKdERwhlWy/1EdM6IYT7Jy/TWKqxVvD31Y5h1OioX1kmc7ep
	 idk1+3Wy3cd5D5XDb/qsusJpIhUktVApa0hb8M6CWH22wIEvPBdHcG3HzdwMRFNym8
	 dipijHTZ5s+rJh0BbxX0Uxh0G9bU2s9EuEtNEONPBiHAJ3N9muVjK2rBmK6YNNwuAU
	 KcTNz+AoDpEBi5PSXVRlrwiAHVVG0S2wibFrrXx1qhIHqI90YuZw+S2mh7/rLF0erd
	 DcvaTSh25m5Sw==
X-Session-ID: CRVbLDW+TGSgzXVMleP1Ew
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: e9KqKqMlFqJZ+HmXFxvq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id CRVbLDW+TGSgzXVMleP1Ew
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:39:17 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH v2] btrfs: avoid divide errors in device replace status
Date: Fri,  4 Dec 2026 15:39:17 +0900
Message-ID: <179636379461.1106205.11311185197908776373@skku.edu>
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
A nonzero device size below 1000 makes the inner division truncate the
divisor to zero.

Use mul_u64_u64_div_u64() after handling zero-sized devices explicitly.
Also return completed progress before the multiplication when cursor_left
has reached or passed total_bytes. Otherwise, an inconsistent cursor can
make the helper's quotient exceed U64_MAX and raise another divide error
before a later clamp can run.

Fixes: e93c89c1aaaa ("Btrfs: add new sources for device replace code")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Keep zero-sized device items valid in the status path, following Qu
  Wenruo's explanation that device removal commits such items.
- Return completed progress before multiplication when cursor_left has
  reached total_bytes, covering the additional divide-error path found by
  Sashiko.
- Correct the Fixes tag to the commit that introduced the calculation.

v1: https://lore.kernel.org/all/179621415210.2663592.7568004661797615598@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/btrfs/dev-replace.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
index bcc8f5713fd9..8516227c01fe 100644
--- a/fs/btrfs/dev-replace.c
+++ b/fs/btrfs/dev-replace.c
@@ -1063,6 +1063,7 @@ static int btrfs_dev_replace_finishing(struct btrfs_fs_info *fs_info,
 static u64 btrfs_dev_replace_progress(struct btrfs_fs_info *fs_info)
 {
 	struct btrfs_dev_replace *dev_replace = &fs_info->dev_replace;
+	u64 total_bytes;
 	u64 ret = 0;
 
 	switch (dev_replace->replace_state) {
@@ -1075,9 +1076,15 @@ static u64 btrfs_dev_replace_progress(struct btrfs_fs_info *fs_info)
 		break;
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_STARTED:
 	case BTRFS_IOCTL_DEV_REPLACE_STATE_SUSPENDED:
-		ret = div64_u64(dev_replace->cursor_left,
-				div_u64(btrfs_device_get_total_bytes(
-						dev_replace->srcdev), 1000));
+		total_bytes = btrfs_device_get_total_bytes(dev_replace->srcdev);
+		if (!total_bytes)
+			break;
+		if (dev_replace->cursor_left >= total_bytes) {
+			ret = 1000;
+			break;
+		}
+		ret = mul_u64_u64_div_u64(dev_replace->cursor_left, 1000,
+					  total_bytes);
 		break;
 	}
 
-- 
2.43.0

