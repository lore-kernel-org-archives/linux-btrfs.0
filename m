Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353848;
	b=Ze0KNqZtmjKXv8Gp7g7vdRTjJEjuRZf7x2H5obQvVlzHaMRWakfzho0PxjxCdft0NNew
	 JnbmyagA0eqaidabAbBmDGmeuSWeEQnDIfxoiqPSY34eKj+ZPdc9YveCfoX/TAJ30K9JG
	 zUkSpoPFTeKaUm6O6fqdZumOCzMn7sxSA9qyXqUc4ekmsBX3Cd/cros2V9SwhU/Wg9WNt
	 I4FInQQ3wXdBT6t69tUz8aHg/aQyXe2tuN7bh+vP42FEtKhmz4dZ4n+ceeSoWt0Rp6jIn
	 6TuwBSMMpTw9tkXwrZ/p3KTmnShZQo+Ojt6OIa/umIK3ncToy3/PhnS/y4/w9fyRhLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353848;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=L0qWtHakPow8Bxu/Fw0BPwE+Vi8KLbPucWbDEIPr6Cc=;
	b=sNMhz7/+21Y8KNlJYAEQASp2yTVsgW+nlVA55LdviyY0s0WSTAnw7ZxyeeTNC5I7DS/1
	 f+t5mOnc1UYSPJ+nyEwZXBMh6nJ6oSxOOmFgQempxF/nIWs7EO70zMuFkGNBOiYPhC29Y
	 tv0gr5L7htOtarP5k3Mk7zJBdOU1BJdGDVAur44zq64dQLUVXEECVFeqp7fGQbIkDOPbh
	 CO/+3iPVJ101pQHfu6Q9Uz0ncBq5VtewVgy3tbaG54yqcek++zraMW5mYFRV0CvRTWbMn
	 OktCbrnGqWrOig02Fe4+loIyB//6g5F4IbPZLdm93U/42u3VFjIItbdVyvG4UFkpHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Txav+Dob;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A14C606A334;
	Fri,  4 Dec 2026 03:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A14C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Txav+Dob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=L0
	qWtHakPow8Bxu/Fw0BPwE+Vi8KLbPucWbDEIPr6Cc=; b=Txav+Dob11Xol5U/+r
	6xyXl/tUo+2mFfO/xetvHFSbp3VUsSjp6Vntem0/qcVkC7N12czMartvaPZ7l62p
	GMGYNh4L8dfbJwr9vTyJ28OnxicosqWut62V4H12yRHfQz866zB5kCUZyCISQsjv
	Hl77PGBQT+kjxyrXX60Hqe6YI=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDXf54gLxJrkarnLQ--.49839S2;
	Fri, 04 Dec 2026 11:10:25 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: zoned: guard end of csum_list in btrfs_finish_ordered_zoned()
Date: Fri,  4 Dec 2026 11:10:23 +0800
Message-ID: <20261204031023.1758536-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDXf54gLxJrkarnLQ--.49839S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww15GFWDWr13GryUGrWDXFb_yoW8Ww4UpF
	y3Cwn3tF48Xan7ZFWUua1Fy3yruws7GF4fAr1UtwsrXa98Xr12vrsIqr1YvFyayr4kZryj
	qry7trZIqF4kAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07juFALUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QEzg2sSLyFkhQAA3K

In btrfs_finish_ordered_zoned(), the early return for
BTRFS_ORDERED_TRUNCATED only handles fully truncated ordered extents
(ordered->truncated_len == 0). When an ordered extent is partially
truncated (0 < ordered->truncated_len < ordered->disk_num_bytes),
sectors at or beyond i_size are marked finished without submitting bios
or adding btrfs_ordered_sum entries to ordered->csum_list.

The loop then compares the accumulated csum length against
ordered->disk_num_bytes and advances sum with list_next_entry(sum, list)
without checking whether sum is already the last element of
ordered->csum_list, causing an out-of-bounds type confusion on the list
head.

Stop iterating once sum reaches the last entry on ordered->csum_list.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 71df088c1cc0 ("btrfs: defer splitting of ordered extents until I/O completion")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/btrfs/zoned.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index bdadc704c..8e966afc1 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2158,7 +2158,8 @@ void btrfs_finish_ordered_zoned(struct btrfs_ordered_extent *ordered)
 	logical = sum->logical;
 	len = sum->len;
 
-	while (len < ordered->disk_num_bytes) {
+	while (len < ordered->disk_num_bytes &&
+	       !list_is_last(&sum->list, &ordered->csum_list)) {
 		sum = list_next_entry(sum, list);
 		if (sum->logical == logical + len) {
 			len += sum->len;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

