Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008397;
	b=QK9BMuTPLOY9xclzp4PsFO2j2gFy3qd9Hg6NnvLqmtSeo+lxRfu8A/8RQvJXPuHNK6R4
	 9VLDW41Us6Raksu6GeRTRRkq9vq0NEbVHy7WHlmedB7I0oTlVB8mFrdn18vnVYvJq2dTh
	 Ty97FgnM96Zw0guQYA1KCJRz5KWtgkSKuMt6Lt5EFMm6Xwod4IvzT0eU1xWsfN3OJM6B2
	 DhQXvivt5mdgwShYEAf4smfgsUVPJMZbC4k9wZeRqXZFbadPCD8UdOyG3BWM+cu3VS6mx
	 U/TpiQVxa80QkSPWohKEJ4L+Yd6yGE+4NnAVdKIqN1+S3RAw92A8kxSF7FZvt9nvYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A+UctIkZBQtWUtqtTcSrv1wjRUirwvRNDRibqhb5X98=;
	b=RwB58PETuk8/5tL48ovNq33DnixRD+9UmdzsY8VQkU41Fr7sxqtIe7ZOh3jtdnDUCGu5
	 qyHbfxOtoY/RxoKVYmOWPZ/Dyt1BCkitfFCkEck6WzDAuHqwbBFWuE0EkR+3/Z9yNGRyP
	 QY/XOP/AKPGFVy4pXLkvMao7i1CdqTDYoXjMUlGoEhfrAR73iCC3VVQvZUVYHSx+nXl6z
	 DLco121uEqU6MAh22E4PKsr33MLzMm4+YNfqxvS7MwI+PQWWarig5QoJ73JjyocrUe3b2
	 oIwPpaDyXS/WqTotZeIkuqGETd5Kbk1cgV8lB/IYHB9NiLYajBSNJA2mL1PMPXqvZfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwxsTR2T;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0C2606A333
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 06:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0C2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwxsTR2T
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so592731eec.0
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 22:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798008396; x=1798613196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+UctIkZBQtWUtqtTcSrv1wjRUirwvRNDRibqhb5X98=;
        b=cwxsTR2TQCkPOwhb/2O/hTyhaS4W5OZUJadrA885B+A9Cyv3yYtTQ5qBAbstBFDonu
         BccuWxI+gVCF+TvZT1V6jqH5xwStL6Obp9f21BRfLEYKVfcVZCd9gBV9/YmZE2gJPx+a
         N2rpmpVSyPaL4G2Z+LJ9z5NCTtrmb06CIkhqhcFrvzSfdLctN2E/hDmyBGgjeYWXFpii
         hfQxmkzgbDYviXJMk12rfYBoSM+tzm1Fp47KlHEboxuJNjdjS1Ng0drzagrgtmzT83Yd
         hOTZ+X5Fi1qx9dj3U0NQMdK2EVaBrrN4fSs+jXDz98h0PekRXl3t1yXbXh9u/4ogju9s
         lNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008396; x=1798613196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A+UctIkZBQtWUtqtTcSrv1wjRUirwvRNDRibqhb5X98=;
        b=RKiA4OsjPlez/14OyD7envx8GlJ6HzOCd0BTf2lW8VATEo79s7/p9gV8nY0gwcd7Or
         1IgilbNwZMLuWBoH1f6Zmq06X/MVt+B+ahX76/KP8J52G4rAkjabIHdbj62qIpvDtGwS
         AYnkQy//kXJXSUKRuyyNWenAgWJb3Xxw506SQYy7b6OumT2dvwfZXvgJY3PsU4wOc6qC
         fpldpvf5BcfYT4LKwl5NGtGU3j9UTtRWZ6lFV3ivqNXydOi1J5rVYDkB2Wzjr+UjPacJ
         NCBM2qjECn7JjzslokyHTyK/x51loS4uLm/uRagzX7k0HQLYHCPxZpudl1BZZuKiDZnM
         hVcQ==
X-Forwarded-Encrypted: i=1; AL+hErEWwjsOaFJkP09W8drScH8AFkIH1upDCc3tZvOGMRTJn0l48mnmgiGJFk0JIniJnM95Cf9DW23K0GNylA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEx9fszMJY29L9AUx1XTrCnLMWvQH0shYFbuUK/W52Rges5hdhC
	YH8lM/BJ9uRGgb40t3fXcXA0NIVFdqFRKeN6YZymmsrMtJLsCaBsTWy3
X-Gm-Gg: AZFdTZeiA4jdT7snRDmE6F/efWNWz65gv5It/lXGpY8jcZVFUQoJi+ZiYPkWAMcYUyr
	/bnkwQUw6NcFI1oODsdcHI/uZPE21Q0AOyWJASUZR898Us5JsHJJGrDW3jeJYTBMz4TPK4MoXo9
	as2qlL9OO9VN9cF7a97y1/KEG2eOZktj9m9ESeFFNahtMxC8bT1i2VfrGNLAoiF+Q8Fh3i0PzZh
	qyh+2woT16OqzrK9EQn7d54QGONA8eWb0yYAczT+L0ufxquzD/kaaXAN3jgy9iYQVmdUGLRm+vr
	5cMlgKcBkNzhHx/qZkjExvNb8WCdOW6IN88gfASL74UwmI75Ms8iVeson5sw/glrKOzdnnG80n8
	yBK3FSFhk81Tyvgg3NI/NGSnk1PLeWwfSyD2zW5vQLPPg8otnAReChqF63TZ7omwnStqDf7pqyj
	0HKR12zJQD6jIlRMtC5+n24VTUVAtKr5VvzDHGTp/Y3wP+9uFpcyRRTe2PPCk9uhjVD/kv1unrA
	WkgYr9WTHHndQ/ku/8QfTNH7yevEN8YwWQc6VSFJvSP5cQ6ncgU2JSm/zRzsrMvB+XziC7P8CR0
	m2sSCyMk41ntzgDzgEBr1n5t8qah1sGxR7lDrQH2POmkzLf2h1Q6XcuIPeqhVCN/U3I6T3HUMMC
	Rtg==
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr5484261eec.4.1798008395746;
        Tue, 22 Dec 2026 22:46:35 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm42291758eec.6.2026.12.22.22.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:35 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression pool count
Date: Wed, 23 Dec 2026 06:46:20 +0000
Message-ID: <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com> <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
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

Hi Qu,

> I suggested nothing, don't randomly add unrelated tags

I disagree. None of these tags were added randomly.

In your review of v1, you explicitly suggested:

> Why not just if (READ_ONCE()) other than taking the lock?

https://lore.kernel.org/all/5bfd69d9-5922-481b-b992-1a89a30216ed@suse.com/

I incorporated your feedback and added the Suggested-by tag to
acknowledge your contribution. If you insist that the tag is
inappropriate, you may remove it. Documenting any Btrfs-specific
conventions on the use of Suggested-by would also help new contributors.

> nor I see any reply from the other person mentioned in suggested-by.

Hanxiang Xu proposed this approach in the "Suggested direction" section
of his original report:

https://lore.kernel.org/all/4cbd7a1f.28fd9.1a1e983f1b1.Coremail.xuhx@hust.edu.cn/

I would therefore like to retain his Suggested-by tag.

> Now I also strongly doubt about whether those tags are really useful.

I find this remark unwarranted. Kaixuan and I have put genuine effort
into developing this patch, and the tags accurately reflect his
contribution. If you have specific concerns regarding our authorship,
please state them explicitly.

As a new contributor, I welcome constructive criticism, but I expect our
contributions to be assessed based on facts rather than assumptions. I
believe mutual respect is important, regardless of how long someone has
been contributing to the community, and I think you would acknowledge
that too.

Thanks for your review, and happy holidays!

Best,
Jiayi
