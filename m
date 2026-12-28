Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416659;
	b=cMdyKOaEznCYPuPOU/JaU6j+tMsx2vwWxog1w3SoYXvQ7ZA/v3AC72/2Fxwg+3DyeeRq
	 CfwanBuwwFshXqwwq1lFiUWmusGN62FML2v6QvOc2O8C6YK/UsFZvJNZHg2lDQyJ15Rd4
	 8UEfCzajgjWwvF93ML3xsZmJOtZ+mgmkCQJdW4iN7T/1DeLiroT+Es3lqaCk7dmV+OwYs
	 3ezPgA7KHFyBhpHG3EZ3y5J44Wg/OHVm3R/FfL3JIgWGBLRzRyeV+ly1IdKvgJeF/QESS
	 MapTUhbbsvJpovHwY9QAFtwWRM2+wlonWVZbOq33P5JvDx0Cg30YtwMw8KQAeXb7Bmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mG28PSkKww9qdsuHsQ4SnuNm5QXpwzBzKFaudGquzKs=;
	b=ekWxt9TRPWfYcZcN5tNfhpBaHJInthhkS8A09xG5notY9Nnng4JAxedGlCYxtsUJ1wMM
	 Tp7QO6j6ZqPJEPFaHpa9zm8yDAC1woWIihMA1wBEhB8EpFShHXff817tm9k8HiawD1uyn
	 IVwTidkwIg2x6TysaFF3+Lz30YUxCejBcZExogYzJfbVd/XMMN+B5p91vf8lAttFRNUo0
	 z1T0WykDlpOhCHHFHPWjOstl5bM8ztGcGuPGnus6N4TOhabsTwHX4exwr/AnUNDyAHqc1
	 4ozn761CuiDXCCpyX9AiaWYkz0QM6+Em6uqefTUXcco6/Nf6hcVRgGcaMAPzOxpaZdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7PFC00v;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB778606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 00:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB778606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7PFC00v
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso36419365e9.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416657; x=1799021457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mG28PSkKww9qdsuHsQ4SnuNm5QXpwzBzKFaudGquzKs=;
        b=F7PFC00vZdlQcy1+HrnWdlFZ8hN2VU56eWU7q4ZKkDm09UXTmo+Qw/lP/g3Ooeq4Xw
         N44M7mWR0/MiuVWHKq3lQlVutEL1gfbHmTo2bBW8AUl/8Vk2YsVhiJvZkTUpnoiWjWYq
         JSL/zr6IHQ/Bnp0Y9FGi4DAKcidU1scTLQ+e2AMy9+tsfxgTzM0QWkDW07bEdzpt4Djt
         BoyUmdOT/5AHXeZKBCR1iVTrgbZ5GtzitPOzM7KZr7YS7YcgmkRkLtQQ/pNRLeSNIxAB
         puOqYZz3GDGqaWsvvDrSyqCyG762LqCpybCrzROnwXktjnjUMjBusLRZhubuBB4FbLTV
         t4uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416657; x=1799021457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mG28PSkKww9qdsuHsQ4SnuNm5QXpwzBzKFaudGquzKs=;
        b=g3D+yvCcxN8pp016baqjHXpGvL1LqZ60iOSc94EdUctYUdvFTecgiLlVyLUbGVZt/N
         gwa7PjewMqrpkDsYs1JihoMP0CX85yzbcxF05t6ERe/3qpGPauiJhymazye4WVT9ZDZl
         ox45Sgr861J6TqbjXuoSE0Y+JP7YghXEMEFXNLwuXQ2OfKGZrsH92kfvI/nk8THn5IBD
         71F6tae/I8S/T1GzKIC1cCHFcnS4EOPabc/bSYRnM53k/MW0FEXqyPzheUGNHjr3ZUou
         otaq4YvlBr4CKVj6cdBW1A3PLdrSeUl9ybqZJyPHl1rXHLDcdveQuRx5VtBtF/UFi5Wd
         QljA==
X-Gm-Message-State: AB4q+uHssiBCqI71Bp2Q3Bdgsirjj2dGDt00KXJND+1ejMvpzYzewQct
	4FY/aedcaaz4Y8cEwYJst9nAbyNO9Y7TGe2FI52UX/oOhMQKrpvjvJnA
X-Gm-Gg: AZFdTZc61yJk6YXEuJJgMG65hKG68rKQ87hlmYRyazt5LBMF9l8OnvJxOWdE7PvLl0p
	dnUsT+Vt1kxCPvystiVfFvpMXU0iYcpQXXUyklaiJ5fLM82eOLHfHA5FbiZw9QbxRMKlhCLjmN9
	ymGfJoO+hNzPLVRP6NTXpyWQZKQhXhyPWMd6jOyuwupYOca829YklavgP79hxdMKmxDLwHGSDxs
	my2cyUcAaJLnOJSUyNO2j1RcBiifSBb5XooDa+AIFvMaHstXUTApmKqj9mbvIT9Nfy/mbK8/jCW
	gkDnIgxumNP3z6gJgMX3Ykd84b0fAVJaV1b9xy2NmnnnF7wYQ6GO5DxZsLzaizVpRZTGHNoFJIA
	v0aZj5/g1PfHLkcjPktIspIThJVvh9G7oTO0/CfP3OaOMS+8sQDM8aUznftdus5OyEZz7sOBSs8
	5RJenCer8N1TN9BAnf9aMFIHSH/EOPpiJLNRCnKaUlqYwnNXiOGKZI9gNfWQIll8cmiB0EXvubQ
	jv5WNYa3XITNZaMxUYGXdAeugMGFHCODLBFplXlbhZD6ZTGabNVPl5gLzwNObcRywurOmzgP9se
	P6FNff/I6hp6hj0RPYIAW3sdjTvpIZv9MqmNC024AS13iI8XIhOoSiO5CtaKDMIJsXLPrEBXtht
	UaACWtj4ApvPYp1ZmE4sVzA9OZC0FBNMPNK5GC33+2MU=
X-Received: by 2002:a05:600c:1987:b0:4bd:ccad:aecb with SMTP id 5b1f17b1804b1-4bdcf8c7071mr309450885e9.12.1798416656962;
        Sun, 27 Dec 2026 16:10:56 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm60194688f8f.20.2026.12.27.16.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:10:56 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	Torstein Eide <torsteine+linux@gmail.com>
Subject: Re: [PATCH] btrfs: scrub: do not use a wrong rebuild for readable sectors
Date: Mon, 28 Dec 2026 01:10:55 +0100
Message-ID: <20261228001055.1976886-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <af63478d-2672-4b04-813d-c839eb936a7a@suse.com>
References: <af63478d-2672-4b04-813d-c839eb936a7a@suse.com>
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

> This also means, the root problem is not really choosing which source,
> but replace of RAID56 doesn't really writeback every block in the
> vertical stripe, even if it's free or not.

I agree for your case, where data stripe 1 is the replace source. Patch 6 of
Torstein's v4 copies the free sectors to the target, so 0x99 matches 0x66.

But I think the case where the parity is the replace source is still open.
Patch 6 only copies free sectors if their data stripe is on the source
device. Here data stripe 1 is on another device, which is not replaced:

                     On disk            Used for the new parity
  Data stripe 0      0xff (csum)        0xff
  Data stripe 1      0xaa (free)        0x99  <<< not what is on disk
  New parity         0x66               0xff ^ 0x99 = 0x66

It does not matter if 0xaa or 0x99 is the better content, the sector is
free. But the new parity has to match what is on disk, or data stripe 0,
which has a csum, cannot be rebuilt.

Writing 0x99 back to data stripe 1 would also make it match. But the sector
is readable, so I think it is simpler to read it again. Then nothing has to
be written to a device which is not replaced.

My script from the last mail still fails with patches 1-6 of v4 (7 is only
the hang fix):

  before: data 0 ff data 1 aa parity 66
  after:  data 0 ff data 1 aa parity 66
  cat: /mnt/file: Input/output error

With this patch on top:

  before: data 0 ff data 1 aa parity 66
  after:  data 0 ff data 1 aa parity 55
  good

I am running longer tests overnight, with all of v4 and this patch on top,
and will reply here with the result.

> I really think you two should coordinate as you're both working on the
> RAID56 + replace field now.

We already do, patches 2-4 and 7 of v4 are from me. Some of that was in
private mails, I will keep it on the list from now on, so it is easier to
follow. I would like to base my other replace fixes on Torstein's series.

I would keep this one as a separate patch, as it fixes the read repair, and
the bug also exists without v4. It applies with and without v4. But if you
and Torstein prefer it as patch 8 of the series, that is fine for me too.
I can also add your figures to the commit message.

Thanks,
Christoph
