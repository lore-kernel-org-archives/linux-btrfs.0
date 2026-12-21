Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829957;
	b=tMR9087Te2vlgzUBsd7yxPl7bST5xi4UnObntngfmOt8mB6yQE5yIzBIlI/Rby61wbky
	 ZBgCGW6Y3LMFoaxsVzrerJjsDbAkI2z82gusnbegWtmcaGQ1n2Gu3CNtbh5DJ+zxCsvt5
	 g6dgdoEWghq0+uaM2DItFgF73Skgt1WpmjQY/ek3l1ElBPh8mApVhONo9YoterieVqAXB
	 Hs6T28id/HEistcdE8GxzKjyXIed65rG6xEFgSxRXIwL/k6JNbKyN6BnMxq/yq2IHsLK9
	 htmM37RmE7FytUKgGMq2H/2PVIaGsDSTW/mSqW/eAKhGRo6HxCb5Z/Sw2Awg2uW2q/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829957;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=FK+gULVmx88Kr+SdWSKHwuz4VI9q0PZsRty6v5I/1hY=;
	b=uj28Rs0ptvNnCws4eopcw+cxdAcOaeJNiEBb3GkibFhmYMyqxFRFq5FX7Cb3ZAHkqwXX
	 E/1J32IlUY8bMZUCUiVLLj427ofvn6PMTYdc4jSiSC+s1po5ce2awhnNSm05HW/8ZqEmW
	 JnizNlDndMtapQp2BsNl/Au8O/f7rcExviLAHEV/Ryfup8IU6j8jMqFweG5SAQG5Z/gIs
	 wytAMhb8AWcmc1d85p9oxExHDs38fgjfmTS1t6QRpccHR4184mrTXHHaENg7Ay6YPHOY+
	 EbVD8zGo1h9f8lzsfOdghKOFo6bLSK4v6TQbGh78ynot/0P3FjLHbQivXvjPodmrsxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F12606A332
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 05:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F12606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S13;
	Mon, 21 Dec 2026 13:12:34 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: David Sterba <dsterba@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: replace smp_mb__before_atomic() with smp_mb() before
 test_bit() in ctree.c
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992658.3852368.12476236572641103425@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S13
X-Coremail-Antispam: 1UD129KBjvJXoWrur13ZFW8WF1UZw47Jr1rXrb_yoW8Jr1xpr
	sFkF98t395JF4DtryDGw4Yv34S9r4qv3y0y3yrZr1fAa13JayIqryvkr1xCwsxJrW8Xw45
	Zwn5ua43ArZ7AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__before_atomic()` with `smp_mb()` before `test_bit(BTRFS_ROOT_FORCE_COW, &root->state)` in `fs/btrfs/ctree.c`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `fs/btrfs/ctree.c:629`

```c
		return true;

	if (btrfs_header_flag(buf, BTRFS_HEADER_FLAG_WRITTEN))
		return true;

	/* Ensure we can see the FORCE_COW bit. */
	smp_mb__before_atomic();
	if (test_bit(BTRFS_ROOT_FORCE_COW, &root->state))
		return true;

	if (btrfs_root_id(root) == BTRFS_TREE_RELOC_OBJECTID)
		return false;

```

Analysis:
LKMM combinator misbinding in `fs/btrfs/ctree.c:629` (`smp_mb__before_atomic()` before `test_bit`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
--- a/fs/btrfs/ctree.c
+++ b/fs/btrfs/ctree.c
@@ -626,7 +626,7 @@
 		return true;
 
 	/* Ensure we can see the FORCE_COW bit. */
-	smp_mb__before_atomic();
+	smp_mb();
 	if (test_bit(BTRFS_ROOT_FORCE_COW, &root->state))
 		return true;

