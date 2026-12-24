Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100725;
	b=bJIPNo97KaXdievfeg9CBUL9Sy8MRoCZCbY74EttsVyDLuCfVes/lhCy6/PJcPxGXvzw
	 JfEr3faV12SozzIZiMhi5h+SWwZorKyniR/i43ZlUxXRhPFAV3wC0wB8f9dEOfKTwZE49
	 h00+tL8SKRIgxcrB+KkUwj3BeDEk6Y5xwUb38l6mb5sxZfCPjjKwUmKO8R3fSa201h7O9
	 FNTLIQGxje1leRtP0EP8dYqQtgaTMDr0+FD/1XAP8fy1UhzgmEcNuidGu1/0pesxJSKc4
	 pnZJnI2bZXCDnITkAyF9oN/iIAUjIhJOezLJ22ufb9L3JAmEhnMXwFBhyiPzR2K0Z2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=w1Ppve1eT0xkir6jZgwdNKDVMMcsWe3Gka/FWW2ic5I=;
	b=4HZIu0DvQ1DEHQ9r2VFadHFLTb4k8es5dfekODHE6v7T7UPHSrVmjQ0d2fLuKDIxc3Ob
	 LScMhgd58xl3y6+qYTJbJ9Vcj6fwSrC/+UsI3vH/75X0ECpUkWSqNgiUN8/2NRxuciLk4
	 Lgcfyr+llhxVF/NUO4kj1wDDunXKizhRcMkRzItevbM9XGm7+UqD729R3kJFERPcPHWY1
	 gGisPYvNY5LEJzCu3aU1mItV/zpMxMYqR6BCa2XDxO5kr1yN04JcjZ9MOvW32qWMmdeYq
	 pd+JSXihyhGQNAiqoBaMJVjSSsQNKUGzTAB5QlmoeM5Zc0ijFfMBz3e7WI5ksgZNmCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SufENVPG;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23498606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 08:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23498606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SufENVPG
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so18242845e9.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 00:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100723; x=1798705523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w1Ppve1eT0xkir6jZgwdNKDVMMcsWe3Gka/FWW2ic5I=;
        b=SufENVPGJzmP27/z+OhFRrEsqbwXw0RJErDbUWc/rySF/pGu4ZQRehz0YN9wIIXMJI
         C+2hzhALPjKkvTNTIbYLqO2CcWL99L89LYSfiUWceQsFQjbNg9GsW5lTG9LrDqlDkEdq
         zED0GkCfsn1XjioogucwcjVrfksSkSXRERYNULDQZpOPpTm4Lgm/nIKvCS38I/lwfgzb
         LEnavSIlS9gEMkOdlKwTfOrIO5Ap3Q3OgG3nU3W/ge/CU29ex8OALW6y/weHq7auIfZK
         xjj2NjwQuMjcznYDdsZZItfMfJmH5sDmddVsGWRo+rIipm1v81v8d1025iC5Gz6QLXlr
         0wQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100723; x=1798705523;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1Ppve1eT0xkir6jZgwdNKDVMMcsWe3Gka/FWW2ic5I=;
        b=R3MA67PcUnejTpSfcYuBBBE2e7CD11USvWOrTsHI1UmQtGclt8wnM6/LpXpL8b6RPj
         iF6v+mF7z3of6NYt9NJB1j9cGYBTZ2JTWDRHK2TUM15fHyytjn9q9YyUEuav7OeqeH2B
         8vERiKJrqa7WGnkYpaSbw2G05e0YC3PFQs+xXiYd3iuQuFzTUwZ5JaJvz0wNT23lELZx
         9efW587oMRRB0VTMUbMi8S2so7Mk2maQajZlAyDBcQTABUX7OJc6lav/B+RFRqgzbW1o
         TaYl6lSyZQ2b+pUF/c9ycvKSbeaZ/t010+a8piNfA1PLajhOVBfTtpMvjm/qwRtm9Ed9
         fT/g==
X-Gm-Message-State: AB4q+uFi9YsYp47Rxoa1ZerQXtFufPVHPPfXG1p4z5C1Cf/nr+hPSjh2
	ShbTtERKkaqjZIm0rDYbmvKJq+QW3SCTXU53hiN255ahUCZkUuhssE6y
X-Gm-Gg: AZFdTZcgMgDVNxAmN+VJ/PXa6sbUT8yZZyswRJUikxVVZu6TrItC0/jg67qdG5L3Wn5
	wN48/kbYiMhWLpkIyxh/0MwDFt4eP4cgvc73d6fIEyPmqOaUVCu+/WJCfYB8jHiEvqMNqVvB97i
	DJdGhZo6FL1L+xZ88P3BjWuyAYtA6/IkWMVAHRdc9/lwcm6D2E9ngPaFbPf+fC7qImeUTg2zbwC
	IqglTm3wfeTncN7yFU2RMqlmf2PJhmqaWLIC3JYUWOFhZfweNpGoBqfj4XJAuROlYYWmeOC/5RN
	WZvzyrELjNq7nBzm2IdL/UEtBxgZte9TDPdfgZUyEmG4D8rHXXO3/0eLjremSlgwlU/ilw/dpXN
	U3pdYKzNvN32CX+SRHVQFYgQ62Kmxv4wa0PJe/eWTgigHUxTnmicnL7NQLNNUbiywQAOWrFkRM6
	UOl7UAm4UaQyG1VarkWf896EAWrtpZoFK6rslKfhifgPoTjUfWUSujAPkawY3RQnrKrkMZxjTv1
	g/elI9fjGB5hgrCzXY6JP/e22LgnMLEOoFG5WU34sXV/amTUnuy6h7Rp4Bo74Q5V2GlvDPI4h9z
	fy+/MCSL5Zmx2KUzzkm6A3aVltBMVirKEMBXM6UsC+WzN2yKpoXoLiUzEx3PMtFr0HEztzvquPJ
	zsyRu1y1QWx6vMgC5J+ijucLQAwInvmiVTrkStUxTtQ+UHb5ELHX34mfF0LiTg8Y=
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr141242305e9.5.1798100723469;
        Thu, 24 Dec 2026 00:25:23 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm397121665e9.14.2026.12.24.00.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:25:23 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Torstein Eide <torsteine+linux@gmail.com>
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 4/4] btrfs: scrub: copy free sectors of raid56 data stripes on dev-replace
Date: Thu, 24 Dec 2026 09:25:22 +0100
Message-ID: <20261224082522.400128-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-btrfs-raid56-replace-parity-v2-4-d994f401eff9@gmail.com>
References: <20261223-btrfs-raid56-replace-parity-v2-4-d994f401eff9@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the Sashiko comment about full_stripe_len in this patch.

After a balance from raid1 to raid5 and a replace without a remount, files
were lost if another device failed, in 3 of 3 runs with v2. for-next has
the same problem. With the change below it was 0 of 3. I only tested raid5.

Feel free to use it, it should go before this patch.

Script to reproduce:
https://github.com/Styx85/btrfs-raid5-raid1c3/blob/main/tests/convert-then-replace.sh

Thanks,
Christoph

Signed-off-by: Christoph Berliner <caberliner@gmail.com>

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index b93fba0000c..b6de3c55d7b 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -6605,9 +6605,10 @@ unsigned long btrfs_full_stripe_len(struct btrfs_fs_info *fs_info,
 	struct btrfs_chunk_map *map;
 	unsigned long len = fs_info->sectorsize;
 
-	if (!btrfs_fs_incompat(fs_info, RAID56))
-		return len;
-
+	/*
+	 * Do not check the RAID56 incompat flag here, it is not set yet when
+	 * the first RAID56 block group is created.
+	 */
 	map = btrfs_get_chunk_map(fs_info, logical, len);
 
 	if (!WARN_ON(IS_ERR(map))) {
