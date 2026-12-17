Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480744;
	b=C2Jyclf68+flznWC+Uczn8uvSZ4oQ5JawQh93mRO20qDsbhhk3ZAApyq66D3XLusc7Zp
	 fjywAygmigGk4OkFPwn7uzH41+u50i9lM6KPS4Jdhk1rHqVpcblC0LY+lzIiiI1GK7SBm
	 z3EjWFwgaK2UMRP73rXiXbZeaMhlv6rW72tfWHr0/RMjSu8gNiQBMI0cOBaCNicHjsIJ0
	 C4mzfS/PUC2cxX06igyJBIcwLHrDWmLI2jUlu24AGoCDQ4Uj6cKt2KVGiQyowdAr37xSl
	 4QUAdUb1SqLds6hYFFdvrZxipuO3lQQFJ+3KFodW7yfeK4L+2Y6GaclcIBiVX2meglg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480744;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=P/OI3LbCDLJxCPN8xaG1rznP0b2+KvDoxYKJYkdVPZA=;
	b=E7TUVRxa81S//r7Qwhhr64ajNdjRmYxrFqcJTBXl1zTQ+5xQvchO/EdDIKSqpAThQDK4
	 xpL+TTGH6pbnnus9quWW2MVTpUKcbvPHOWGB75geo7LG1uueZ9dFMA4z95b3o+G71FL6o
	 puiery0LS2pbYlnEPvzQVZUiv8Pg1N8ABL6dQGuvri1K3omLrPkf8rlqL76ltqhREsMAm
	 C8sOYvrR7ShfbkK8hpOSKFpPQQCcoYSvm4YePuSQ0SXL50zRDph9la573IgCymM8a6i9y
	 LlgFK/OY33KRGzj3VjU6Fee8rraDUGKt31i/zBxb1C0ViwEBqSKfdcAp34EkGMQ828Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mDMb29Wx;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mDMb29Wx;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070BC606A326
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070BC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mDMb29Wx;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mDMb29Wx
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5E1AC1F7A0
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480742; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P/OI3LbCDLJxCPN8xaG1rznP0b2+KvDoxYKJYkdVPZA=;
	b=mDMb29Wx0mr1EOvaRzTXNVt/asTtTMb9IH566vbIIj7BhQW/TMe26xQ7GD9F39z3o2K+es
	/IZ3zq/c+WOMJOBIyAznYgGnkFgvIHuwsMLR9XX9i7c4J8MYW/F9l6xGW/Li0X4EhKaKhq
	q5UwBcbWgJdUi2gIcI1zNIGahAFlOag=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797480742; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P/OI3LbCDLJxCPN8xaG1rznP0b2+KvDoxYKJYkdVPZA=;
	b=mDMb29Wx0mr1EOvaRzTXNVt/asTtTMb9IH566vbIIj7BhQW/TMe26xQ7GD9F39z3o2K+es
	/IZ3zq/c+WOMJOBIyAznYgGnkFgvIHuwsMLR9XX9i7c4J8MYW/F9l6xGW/Li0X4EhKaKhq
	q5UwBcbWgJdUi2gIcI1zNIGahAFlOag=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 607341348F
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id HNV3Lx9hI2szJQAAD6G6ig:T4
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 04:12:21 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 3/5] btrfs-progs: map-logical: do more sane validation on the range
Date: Thu, 17 Dec 2026 14:41:55 +1030
Message-ID: <7717369f266d9f26ce6fdc85f00b95504ddc69af.1797480682.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797480682.git.wqu@suse.com>
References: <cover.1797480682.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

- The range should not overflow

- The range should be aligned to sectorsize

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 Documentation/btrfs-map-logical.rst |  2 ++
 btrfs-map-logical.c                 | 20 ++++++++++++++++++--
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/Documentation/btrfs-map-logical.rst b/Documentation/btrfs-map-logical.rst
index 34c1c092802b..4aa2bdec2e02 100644
--- a/Documentation/btrfs-map-logical.rst
+++ b/Documentation/btrfs-map-logical.rst
@@ -26,6 +26,8 @@ OPTIONS
 -b|--bytes <bytes>
         Number of bytes to read.
 
+Both **logical** and **bytes** must be aligned to the sectorsize of the target fs.
+
 EXIT STATUS
 -----------
 
diff --git a/btrfs-map-logical.c b/btrfs-map-logical.c
index db6bc568407c..ba80c0db963a 100644
--- a/btrfs-map-logical.c
+++ b/btrfs-map-logical.c
@@ -25,6 +25,7 @@
 #include <errno.h>
 #include <string.h>
 #include "kernel-lib/sizes.h"
+#include "kernel-lib/overflow.h"
 #include "kernel-shared/accessors.h"
 #include "kernel-shared/uapi/btrfs_tree.h"
 #include "kernel-shared/ctree.h"
@@ -160,6 +161,7 @@ int main(int argc, char **argv)
 	u64 logical = 0;
 	u64 bytes = 0;
 	u64 cur_logical = 0;
+	u64 end;
 	int out_fd = -1;
 	int ret = 0;
 
@@ -239,7 +241,20 @@ int main(int argc, char **argv)
 		bytes = root->fs_info->sectorsize;
 
 	cur_logical = logical;
-	while (cur_logical < logical + bytes) {
+	if (check_add_overflow(logical, bytes, &end)) {
+		error("logical %llu and length %llu overflow",
+		      logical, bytes);
+		ret = -EINVAL;
+		goto out_close_fd;
+	}
+	if (!IS_ALIGNED(logical, root->fs_info->sectorsize) ||
+	    !IS_ALIGNED(bytes, root->fs_info->sectorsize)) {
+		error("logical %llu and length %llu are not aligned to %u",
+		      logical, bytes, root->fs_info->sectorsize);
+		ret = -EINVAL;
+		goto out_close_fd;
+	}
+	while (cur_logical < end) {
 		struct btrfs_mapping_tree *map_tree = &root->fs_info->mapping_tree;
 		struct cache_extent *ce;
 		u64 cur_len;
@@ -250,7 +265,7 @@ int main(int argc, char **argv)
 			ret = -EINVAL;
 			break;
 		}
-		cur_len = min(ce->start + ce->size, logical + bytes) - cur_logical;
+		cur_len = min(ce->start + ce->size, end) - cur_logical;
 
 		ret = print_mapping_info(root->fs_info, cur_logical, cur_len);
 		if (ret < 0)
@@ -265,6 +280,7 @@ int main(int argc, char **argv)
 		cur_logical += cur_len;
 	}
 
+out_close_fd:
 	if (output_file && out_fd != 1)
 		close(out_fd);
 close:
-- 
2.56.1

