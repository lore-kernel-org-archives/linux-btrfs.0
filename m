Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796345950;
	b=2XFVEFiZFdRCOFoqGI6BL7Y6WqLaPCC6LYS3SmaKWhn+VNoQEB8VrdHuLftMw0KVLMAb
	 orYFfliESoi1136oka6HvDMR/9wJPJND6wDZhJa3r5J7s2r0aI/grl4WFZLPaNHSoBnHQ
	 X3bKf8DiAHh27ATcLJyjbrmPHHFHx+GnUNDHwp4btJVnDILIbnGRnhsE1IGPGovzkHOjj
	 4H08wb7GORwWt6afI4R2KBE+yPWwy4BLL7T9JpPlFubZl3bmhXzjO+m+5i8DR9PJMzP6y
	 EFDt2l0iEpEqJOpwr4Le+oBKkBvhFgzOZoMRNv954CB8++oaa8DOa7o27cWZKINooXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345950;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B/RpboP66RoI1QtWWygwgxpYyNfCIGa1oHbQT0Dr7VM=;
	b=dQ3LdF8rJCF78Msulq8d76j5DpppMcCxLlJoIqMdAdpWN6EI+PaGEpTAtmq8aDIUvPnA
	 nzPV8ds7ZnIfhEBv9QI8EbtS9FK4ynhKZGVZ4HYvDtV8e2Ir3PcCVDVzQdfGmyBWq64AV
	 QLEsx3hqATTOgHlTkBAecYqQcLMJOIapnAz02rCRG+XImfU05ndjJZ8JXC5mwHIafl/fC
	 eoHuVqaEyx4oSAlYfBxKx6e6f5y8579Ot7rpKu5/CHIjnnBJuTAD7zbf6BJ11HwMjFuVl
	 Yd/2nGHiHGuPV9QBf2GN7lvpCX7OHyp+fQDsUmQf/EXDvmeetsXUg/HO59ZaO0FIwag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgzJT3+h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B48606A332
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 00:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgzJT3+h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796345949;
	b=x8OU/WvrtOu4npwc9uAgYoioHvgU/EW1J38FuaxNmql0ItQFwmcL4XuGwXpMiPxBH7xn
	 UN0VOfrjO1UNoDMAqBMN1WWmY9bKUAf+ki3yRyKEfTCu++gTTFMCIEIG0sHNHNZg9uVHD
	 lXaKCEA32a2zITd7phTZ0U+ec+k1UR/CSDohw16x7/8J9DmmDY8IAagsWWRwYoy/Stwwj
	 bIctPzHTUuPMeISo6wGnw5GAOY9XOxGSVaY5i2womo3ZI05jdfS8cPIfEDybqpVDMb3tA
	 Pfp8n3/WgQ1iF3AH6hiOLosqlkjUPsxkph62oVVbAjAGpVDwvaYuxmCrMf556xbn9kQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796345949;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B/RpboP66RoI1QtWWygwgxpYyNfCIGa1oHbQT0Dr7VM=;
	b=kYBvK6gUansF5Tp4dJ1dXWJRompdpsM02i0/8OMrx+5yztqgpm6MAtnnO5KqW2TwN2jG
	 cMx0+ZEdFm1GKcr1ArFhvs7GSosqTP79sHpAoWtCCrVd+GqlLwoUoQgFJo04hqMnTWuln
	 voK2RtmthnC3kpyjXtITk3GSsItABLAfaO7higcB+gV95q4s0CcDn3dABpod56WSCzobc
	 k3gG/9Lgu0ZnzsVVMG2MYxEk3cboUTPJkWEdebsaeET0uunFHTv7BJqT1REZPqieSsCRt
	 uys83e7kuCCyUuAaqPW428JW3z/P761dBe7rjTw9nokyqKlyq6ZSRurStE94FIPcaOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B6DB1F00897;
	Fri,  4 Dec 2026 00:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796345949;
	bh=B/RpboP66RoI1QtWWygwgxpYyNfCIGa1oHbQT0Dr7VM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HgzJT3+hvwuVXU7ycX2Rajq2k8ptr7hv1FhCD8VUaMRIKmxsqtPeNmrI2gj0/T4+D
	 3VpoggnATmLb10ngM52i7muXht6vpNmmwp7qb0B5eDkUOj4yssGgQSIrJO50D3jVwI
	 D2DtaKOj/kndGDbSfKQ/sSLTtyiX48F46IW9xDf8GJ6PqeXZ05v57Y/PdD3PUMDKl7
	 S0LcrYBZf8V3JAr1aoqCQ9k34UDh3B9LzwJWfHPw0mC60UMu7szkURq5AC0enfKgTj
	 1ocVL+YdTcwLpPXuMGBVUrKbuYt17pGWuoms4yUBNj7zZnRU1lDmYflpUjfxyyMJ4w
	 4Wn5Lu2nkexMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80506417FE;
	Fri,  4 Dec 2026 00:59:08 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Thu, 03 Dec 2026 18:59:09 -0600
Subject: [PATCH] btrfs: send: only skip the exact security.capability xattr
 name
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
Message-Id: <20261203-kbug-l1999-v1-1-d786c2c1a2a3@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAFwQEmsC/yXMQQ5AMBBA0avIrDVpR5C6ilhUDQZBWkQi7q5Yv
 sX/F3hyTB6K6AJHB3te5gAVR2B7M3ckuAkGlJgplIkY670Tk9JaC5unqsEc0UgLIVgdtXx+s7L
 67fd6ILu9B7jvB+X+7dZuAAAA
X-Change-ID: 20261203-kbug-l1999-c751d2722a0c
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Marcos Paulo de Souza <mpdesouza@suse.com>, linux-btrfs@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796345948; l=1739;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=nFQ0P4wDhDw/jggfzpEm+4a/+0D8ezsUhkOJPjBdIJI=;
 b=5dz9luQXge0VA0LYcm6XrYiXKTlA/gqwfeQs9RyjNmK+CEWx3avTO2ReBJwnzy0hr+bkKrK8x
 JpmKN+FXu0dDAfXA4pSBWYnP7n7ol3FHX4squJkxuzg62L/5b+BN28g
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

__process_new_xattr() skips xattrs for which strncmp(name,
XATTR_NAME_CAPS, name_len) is zero, because file capabilities are sent
later by finish_inode_if_needed(). The comparison is bounded by the
length of the stored name, so any name that is a prefix of
security.capability, such as security.cap, also matches. That xattr is
never sent, since finish_inode_if_needed() only emits the exact name,
and it is missing on the receiving side.

Compare the length and the bytes so that only security.capability is
skipped.

Found by a static analysis tool.

Fixes: 89efda52e6b6 ("btrfs: send: emit file capabilities after chown")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/btrfs/send.o; no new
  warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/btrfs/send.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/send.c b/fs/btrfs/send.c
index 3cc7749f0452..611baab803d3 100644
--- a/fs/btrfs/send.c
+++ b/fs/btrfs/send.c
@@ -4862,7 +4862,8 @@ static int __process_new_xattr(int num, struct btrfs_key *di_key,
 	struct posix_acl_xattr_header dummy_acl;
 
 	/* Capabilities are emitted by finish_inode_if_needed */
-	if (!strncmp(name, XATTR_NAME_CAPS, name_len))
+	if (name_len == strlen(XATTR_NAME_CAPS) &&
+	    !memcmp(name, XATTR_NAME_CAPS, name_len))
 		return 0;
 
 	/*

---
base-commit: b693d14c8bd748cc06c23375c146bc1a3c0cc22f
change-id: 20261203-kbug-l1999-c751d2722a0c

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


