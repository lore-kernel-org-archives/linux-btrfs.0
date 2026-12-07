Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646400;
	b=En2hTHiVSZH6Us8ze1KAtQt1D4DpIeGB6gklUJ5HGxMU32atHpvP6Wioq1PWLi7+BgRs
	 XiHC4+cyj4nxbeQRpfPhbgA/br5yytb/if/lPbb4nP+w4qeDv8zISHwP3GBjiHkXiY9tY
	 zmSLIBhdugvpkuLE0aG+yEKrm16r7CIZVi4v+wmLkxaDwrE5gpD0uxAlvW29B4R49PuvL
	 Fx0JYP31kHv6YiFDUQysQKI2LnaZNXqK/ri0lGOcyEP1nEjNQfp3+ggGZU6+C0XsOg493
	 xsVDEjZMNybs2ENelZ0DuuoLhewTFbKR58AIp7IiRzfPAvU1Hr8lF3p3Mc8dAb2NXag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646400;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=+6iqfcnOzvLXJ/JX+TsFh3zz0x0ihMq0XThxOpfG7bk=;
	b=XOvSOBpzpFIZXpIy792Abs7/GvxQvLVgrFyOZRQgbwPnvnPEjUcpEv2Dx7usEwJMQxlp
	 iO+IR6dx8ndg96qCoRXyoIdBh/zBZsLOJ3rYHjgaMDoG5gZtaJGPir1zCDRwMyxea56CR
	 WgKTUrpZ8jnIMExKSrjLWFHzYIZA9BnK0YFxsxUiXoA7+/fhj+WSEMQhA+Gb5q9YuOj81
	 +cB3bRb9Wa72Ub5FiGayIRq+BK5L4uThalqCjtaUYGin4oyRyw8xYIWj78tGR3ywfLPvB
	 2wN022LqSaBmC53y4c/jf2wYqfl0oa9tH02PXYoU6HSf4mZT0ykQDriQ7y9EGqCeBgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=any94QHW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A87606A332
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A87606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=any94QHW
ARC-Seal: i=1; a=rsa-sha256; t=1796646397; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=IexYfIm6hhVWLtRvh7ME3lxeQ7aI1UFN7+lgVh5t9a+U6y2k9lJHcMGvp/c260cnE7SjaTsTejIaghHMaXYdy7XxQXjROQEV4x3/9Q2wK3wh3jfRn/2VEidSCq22mpVNrTA1HrC1k0Nma+eBlNAjMyQSQx0tWnqIq98g5Q8zf6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796646397; h=Content-Transfer-Encoding:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc; 
	bh=+6iqfcnOzvLXJ/JX+TsFh3zz0x0ihMq0XThxOpfG7bk=; 
	b=Zppgd4c/9w8G9LW24tbBGiQG5NFYF42jy6BnD2nRmkgaD3V5IQQQ1bRQyxs18T/S4sQxbCss6x0WTC4qSMZxkv+J5VFNKR+3jQq30wFGfKzWRaOb81mwYO0vAU10nqufpYrwSzltYXxgZaUSvP2H67Q3Lk3sX1dGxGU2Xn1jI80=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=any94QHWcJtEwgJtKaIVjb84yWXzs9S9H6TwdagA6+bXMM83uyFccHKB2G2XXkixVbWqwQ64j4kinIjIe2kQf6MfECi/B0Yng9XrbE//7aP7xcvee7RJQp09fU/RO5dvOpJdFPBqjtUMd2QZoGGZdjR/gepdIj+LmahXFmb86CM=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=+6iqfcnOzvLXJ/JX+TsFh3zz0x0ihMq0XThxOpfG7bk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796646394878950.0926429367039;
	Mon, 7 Dec 2026 04:26:34 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 1/3] btrfs-progs: raid56: free the zero buffer after data and P recovery
Date: Mon,  7 Dec 2026 20:26:28 +0800
Message-ID: <23f19b7ea9255be3caa4c2849410898eded25497.1796645586.git.me@linux.beauty>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1796645586.git.me@linux.beauty>
References: <cover.1796645586.git.me@linux.beauty>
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
X-ZohoMailClient: External

raid6_recov_datap() allocates a zero-filled stripe to generate the
syndrome. It restores the caller's stripe pointers but leaves the
buffer allocated. A checksum scan that reconstructs many stripes can
therefore exhaust memory even when all the data is readable.

Free the temporary stripe before returning, as raid6_recov_data2()
already does for its two buffers.

Fixes: 008bbd884203 ("btrfs-progs: raid56: Allow raid6 to recover data and P")
Signed-off-by: Li Chen <me@linux.beauty>
---
 kernel-lib/raid56.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel-lib/raid56.c b/kernel-lib/raid56.c
index 1414944a..0b32ad4c 100644
--- a/kernel-lib/raid56.c
+++ b/kernel-lib/raid56.c
@@ -279,6 +279,8 @@ int raid6_recov_datap(int nr_devs, size_t stripe_len, int dest1, void **data)
 		*p++ ^= *dq = qmul[*q ^ *dq];
 		q++; dq++;
 	}
+
+	free(zero_mem);
 	return 0;
 }
 
