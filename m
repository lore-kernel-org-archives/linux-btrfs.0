Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692056;
	b=XiZsdu7CDxHj5dzkvWf3KhcUMkYEfmxW7B1xkbtURhwDY5xCt8OvR/shH2MUHH/Cs4Fd
	 B1nQ0dD6UnAgcBwZIHDJx3wdxH5gfKzkSP79/q1L/jESQQTL8RmwcR9/G7LzNKl1ANZDy
	 xPziktGI/m8uTpnc4RtC9ddWSHpGIaMuTVnhRRve7vEvnRRlYOLJFrasQK59g4FWYWB1t
	 kyjqR0MVlB1tPs24UZ6f4/syzTB8/QvyJBCcOMCg+JOoUVYeF+cjSnjUj4HdYovKQqf3N
	 tkudzmVxsmgwgHtOR8bpnHmOYilwyuHbqgKJKRxS0AVb7Kz8sW1CKN1XyHa0c+DVtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692056;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=EyKgkRxZ668JcRuo+sqOXt6Gdzy/XLU3L+s3iC2R20g=;
	b=U2tufJX/73p7l5r5e0Fbnk3kOqBiNNaryKOhUa75dtTm8HrUhIYzXfC3yn85vUbQikIM
	 9/R8hrvMePl8hBzz462dYQ45CNG+Sv3W3+sl2IcIPoPJO/W3fVd3h5INdrOZfBA29FWNp
	 SHQtyiS2Mu8wq3G/GncG7T+NsT0yWShejb0Sre/anTVi1p8Rvlb0h+g05senQkAf5s2db
	 XZ3A5JpUO74UxkiR5D7shNc3RRY0E9rdFi60il2fhX8rq4OTet5WNDGM5xXLDR3u8PlgG
	 HpnhJ5zhiDGFA9D3FQm5nXKkY9l5KpnXyouXXiRTAJAcI0OPp8uQP064VCZoUCPio0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=Zd4sNcSe;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ihrn8hxf;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEAC606A336
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEAC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=Zd4sNcSe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ihrn8hxf
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A6A7D1400044
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 20:07:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 20:07:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1796692055; x=
	1796778455; bh=EyKgkRxZ668JcRuo+sqOXt6Gdzy/XLU3L+s3iC2R20g=; b=Z
	d4sNcSefkaNufG70MMHH00qOj9XybnJEnl+ROk+THZB6XjUuQSCZl5NrnoZ+JBzO
	FipvGmk1+y5uZSp97cKuwb0KzZ3uExVKQ+0MC4LYs0ya8QSENx/ZzZV1sd9eO7vI
	6fUDpqztz2Djtx3u/kPZMUmDZik0zS7aajdgC78vuAI/sZm56om9Rr0k8Ov65WOe
	AHGF0Z0e++SUpjo/P1QgyYKcVieZcJrmpWPpCwJgzUp940JEj/hG6OzhD6OqfFFt
	C4kF1lbhJDImUosNdEJeLLq3OshePYaMb4wT6qnxmKgS6DMN28u9VePBdy1St47B
	gkS/tMNhkw78yzrBVaboQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796692055; x=1796778455; bh=EyKgkRxZ668JcRuo+sqOXt6Gdzy/
	XLU3L+s3iC2R20g=; b=Ihrn8hxfhRLFKjp4IB++FwoqHpM/4+4Jz84m0ROK6HNe
	fIfpsFLYMbUEFRt+b7Z2S7TBPWxcZ6BY+BdWuFwLr0jbsBE1Z97iQKQBjAB9dr+P
	QLtPewRZdzZ+VSiSU2xm9i635Qnkzz6Pf/muGx0SUIWphWfnmNv7i3h/mot7beqS
	wXAvNc5GqUUp2V/c07vhFL3X7g7Pb39o7QeqJKVsrKsicUjZ+AHMlwVAk4ZUT60w
	lRx3A6K+ZNKjVXIySLNqdg1Z6c895a72qZfnIAGCOgDXfbqoFRoX6PU17OrTyJQ8
	8Xh2z0eV89WdXjspyFwEAiKe5Ssb4+4v12RFQkfRrg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796692055; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:pziEuDWBPaxBwyXYEMRICVg1TS9W9l0cWyQfYsFmgEcr64u
	ZzuA6L6i/TtTTcKx4qTj9uxam5VmFfq1y3v/5Ft5IoOh3fWSwvpskdYm9w6Hyu8t
	tgFM2XvX7qRKhxydWEjG2idLNrL+x39LtTb+TtJnr+m4n5EVz33AmEmOdP/3Gxt8
	QlWlzqfhHwg8s0R94xcv4Dgef5GDYgUdK9YkGKXNLA2fhbbV4oAm2REDg1jwdFh+
	BKzPRJh8RLuLHRKwfFca0bgA2P7eUf4jaEiNJ+8hTjFo0jOLn06PII0wGX2wjvCM
	62nU5/dNevNn5lMwF4aNQlgLTzS4iIZCrxyzW1g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jMxKqHfc/9wnvQdS9V5CxGeumhWzRbhK/Oz29+SDzgc=:b6Jbqx/c8eDwavzF0pZyFlJPLYhkjUEvzY7KvVjBkTU=;
X-ME-Sender: <xms:V1gXa6E091m8bxYRt-kXVAoQTKOe81xujF7dsaJASvkVRyib4ZJJGg>
    <xme:V1gXaxWuiWJHG4XCID3ccKNUDclgLkmVWBerOhyUICsuG3m3VuluF0MN6f0Kf6sEl
    xI4O_qrz87MqiwLT3L4AG8OGXaMsjCNr-lJlRF4mLDftmKs_Th5Ib0>
X-ME-Received: <xmr:V1gXaxzzqoxOoPLpgLR0-1685WSTwsKU7XjHP1ngHCKafFZ4AEYSM-l0>
X-ME-Proxy-Cause: dmFkZTGULcWCmR4eoIHiKvd4uK1eLSMiO0q8yBMBBpPbbmaOPXZ3Fntdl3zjK7Ov0dB3+Y
    cnIs56Xe6yfpvHIwT9j24ci+Ar5IoFg91ABnSakCAlg2Oaema+KhhihpzepZCQhO2bR9sm
    eddmx+nCI0piNsH9wn6cGgO4FGhVBRkKZ89FzXok5OntgynJH1+TrNtBId3JEKQkNh5sOZ
    xOdJWBXzPUtwjfzdKFsDLbZqXN64OLAjy4Ug8OHEBWb9mruZTuFXhUg7z7OkXb+aHR517L
    F6twesfztDFqhKtdSDnLwdEboaPRYcXewNtwEWcmZofEXVPEpeL1fZZAoTzB/PDFCcukXV
    rOHn756TQmNCs+6P8RQEfvjOACsXdpQP+dNhwF7GWg9n5EFmRnWG5TKP8sRWcSbH/Ldokf
    J4Vm4XIh/hnR6FLyl+suR9a3Hd6JVXaaQTqO1LXSCCRxTYJ6BSFV8QYSIJ2i4evTndj2Gg
    nmnxHGXXZeVvNVV/SuQZ4mwz7gVsroYcDPsqu5Og4FP3Y9Tyy+hzHhW5MTvOmvGCbvIlE/
    3/N04CGRYap60XoE9d0Q3RR0G9RlSfwXwCTPozP/NCypYL3TfOzEwZU4vo734nBYWtVprn
    wDhx4HisTi5WHgXFw/LaSnrEDUxaYkqYEq0FUjLFIaa1o+O/boIDTiepjLbw
X-ME-Proxy: <xmx:V1gXa_Pz3gh5HeKmffIhw1me05NbiOBfBim1S4OaZMRrfh-tgfY01A>
    <xmx:V1gXay6u5J3S9XMAxQUgqD0SvnzE7aIn8pMLjDFk7ptDq7od-Tjp7g>
    <xmx:V1gXawNp28JEMtUS8HJJmlllrgJ52VvwXkqn6OEE2kxjooiBbs2RQA>
    <xmx:V1gXawkbHVz2D63OPWJn1P6er5mjkSX6OOzkLSxbLzNc54yfqI0Cmg>
    <xmx:V1gXa4Hox25zXwsy5jasb6sjO3t-qG4BE9V6jjRSgg8ZOCS4BOQEZI4K>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 20:07:35 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH 1/2] btrfs-progs: check: fix missed csum holes in count_csum_range()
Date: Mon,  7 Dec 2026 17:08:25 -0800
Message-ID: <d8de735a886fa03a0d1d7d0611e0efbf2325a7d5.1796692008.git.boris@bur.io>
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

count_csum_range() skips a gap between csum items by advancing start
without reducing len, so the end of the range, computed as start + len,
moves forward by the size of the gap. This means we can count checksums
past the end of the range if there are gaps. So unless this is the end
of the checksum range, we will fail to report csum holes.

Compute the end of the range once and count only csums that are actually
inside the range.

Add a test that deletes the checksum of one block of an extent that is
followed by another checksummed extent.

Signed-off-by: Boris Burkov <boris@bur.io>
---
 check/mode-common.c                           | 10 +++---
 .../078-missing-csum-before-csums/test.sh     | 33 +++++++++++++++++++
 2 files changed, 38 insertions(+), 5 deletions(-)
 create mode 100755 tests/fsck-tests/078-missing-csum-before-csums/test.sh

diff --git a/check/mode-common.c b/check/mode-common.c
index 1cb5e13ae..70fa0229d 100644
--- a/check/mode-common.c
+++ b/check/mode-common.c
@@ -302,7 +302,8 @@ int count_csum_range(u64 start, u64 len, u64 *found)
 	BTRFS_PATH_AUTO_RELEASE(path);
 	struct extent_buffer *leaf;
 	int ret;
-	size_t size;
+	const u64 end = start + len;
+	u64 size;
 	*found = 0;
 	u64 csum_end;
 	u16 csum_size = gfs_info->csum_size;
@@ -322,7 +323,7 @@ int count_csum_range(u64 start, u64 len, u64 *found)
 			path.slots[0]--;
 	}
 
-	while (len > 0) {
+	while (start < end) {
 		leaf = path.nodes[0];
 		if (path.slots[0] >= btrfs_header_nritems(leaf)) {
 			ret = btrfs_next_leaf(csum_root, &path);
@@ -339,7 +340,7 @@ int count_csum_range(u64 start, u64 len, u64 *found)
 			break;
 
 		btrfs_item_key_to_cpu(leaf, &key, path.slots[0]);
-		if (key.offset >= start + len)
+		if (key.offset >= end)
 			break;
 
 		if (key.offset > start)
@@ -349,8 +350,7 @@ int count_csum_range(u64 start, u64 len, u64 *found)
 		csum_end = key.offset + (size / csum_size) *
 			   gfs_info->sectorsize;
 		if (csum_end > start) {
-			size = min(csum_end - start, len);
-			len -= size;
+			size = min(csum_end, end) - start;
 			start += size;
 			*found += size;
 		}
diff --git a/tests/fsck-tests/078-missing-csum-before-csums/test.sh b/tests/fsck-tests/078-missing-csum-before-csums/test.sh
new file mode 100755
index 000000000..fdf64205f
--- /dev/null
+++ b/tests/fsck-tests/078-missing-csum-before-csums/test.sh
@@ -0,0 +1,33 @@
+#!/bin/bash
+# Delete the checksum of one block of a data extent that is followed by another
+# checksummed extent, then verify that both check modes report the missing
+# checksum
+
+source "$TEST_TOP/common" || exit
+
+check_prereq mkfs.btrfs
+check_prereq btrfs
+check_prereq btrfs-corrupt-block
+check_global_prereq filefrag
+
+setup_root_helper
+prepare_test_dev
+
+run_check_mkfs_test_dev
+run_check_mount_test_dev
+run_check $SUDO_HELPER dd if=/dev/urandom of="$TEST_MNT/file" bs=1M count=1 status=none
+run_check $SUDO_HELPER dd if=/dev/urandom of="$TEST_MNT/next" bs=1M count=1 status=none
+run_check $SUDO_HELPER sync
+logical=$(run_check_stdout $SUDO_HELPER filefrag -v "$TEST_MNT/file" |
+	  awk '$1 == "0:" { gsub(/\./, "", $4); print $4 * 4096 }')
+if [ -z "$logical" ]; then
+	_fail "cannot get the logical address of the file"
+fi
+run_check_umount_test_dev
+
+run_check $SUDO_HELPER "$TOP/btrfs" check "$TEST_DEV"
+run_check $SUDO_HELPER "$TOP/btrfs-corrupt-block" -C $(($logical + 65536)) "$TEST_DEV"
+run_mustfail "missing checksum not detected in original mode" \
+	$SUDO_HELPER "$TOP/btrfs" check --mode=original "$TEST_DEV"
+run_mustfail "missing checksum not detected in lowmem mode" \
+	$SUDO_HELPER "$TOP/btrfs" check --mode=lowmem "$TEST_DEV"
-- 
2.56.0

