Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382559;
	b=O3wTwT9+MT30zUHrQBm85oADNd5LWvrK+tt55o/gXACGy6sBIDUBW7Z+TJZ4ieJ9Fbi0
	 gwYaNuNcacu0M7ZdqSDAQ+J/ueLbHb5P8PG+mH/brJc3Z6ZoeWHPnMf69CikjYGLvtPvX
	 p94tRYNWtBZfasZOMMN9APEYlr3Tpd85aOxdbW67jw02eoEl6Y1hXyfdcMGYCgM8zKLsd
	 dUiBWnr0rRseJduw2vLbHA1Mn+oJ+eFxiTSo3dykeRzY7CsgTDA+i0KG29nZXj4/Pyfqc
	 i3jouufxqia0u1C1TvuS3P5hnit486ZiNrbOQqls0aQ07MrwdL53FVSiwJdKV61/28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382559;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=E0XO64mfyECgl9rfX/c5ilou75CsgiuU1lrJ1HUkIDU=;
	b=NesBJkAE1NW1ZBU5ZgGtrfs3+1soiuyHmsz9PVVhPuF7dxh+XMEpo1mCf0f/FZeFlnbK
	 6ifZ+1Eu0Idckj6KZ6RFXWtKlQutg9+xUJIy74Aeodm02EawesuZUzUUN0uBHelEFYJGJ
	 E2T8QTrYzmnSb+lAt2QTgbDRNSzayKePHEV/Ab650qvvAk7WwRx1OyAY8219xwzh+/Q5h
	 pWcwiYq/mu4PGpQOqj9KWpvHZ1jVSrQah6CYNOso6SqcD78cidQjC7+s2b0JLXfa+r/zH
	 pBRhTCwFDS+XAROqO2m0CfjC76JeEoef2MNGPkcpFS65xyFDVuPo+wTYjg4xZYHK+3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=lempert.fismus@web.de header.a=rsa-sha256 header.s=s29768273 header.b=AnmAZtGy;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFAE606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 14:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=lempert.fismus@web.de header.a=rsa-sha256 header.s=s29768273 header.b=AnmAZtGy
DKIM2-Signature:  i=1; m=1; t=1798382556;
 mf=PGxlbXBlcnQuZmlzbXVzQHdlYi5kZT4=;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:HM02tYuTExxmwkLVxEgrFPD9UEcj
   EpVVAwAJkinxo0vcdXoxlvuC8Q4990mNAYXSsDnbn2uoqoaJ0FRHdaq5kSoN7LEWjYhc8lKu2D5
   6vpV7DsXYAM509m3jW6v7keB/1pD7+gXB4vCCoz+TQZ8Lz7OK53JgO+JLpDj984HmNNZSNNEd43
   JzgU8FKQxK0Nbzco+8zBEuZGq6RG8VDn0kkXp8IhHf6dOT/FbjFstokDj/fGVb/iIO7yysvsxxO
   KT1MOqfwVcHtXoGJwYDmCeO2TSwL2B4xU625OQIrVqHFZ/7/bzrcHd2n0QCE8WPWWOkqmmvIpZa
   GIANaqZ+pLan1Q==;
Message-Instance:  m=1;
 h=sha256:
   D8JVTtHPzNqLba14PC5UApd/jR3/9gWvek9jKx35PP4=:
   BO5gc9I4X5piYcDB2FGk8yROn/RpLeSRTMx6fw0XyNE=,
  sha512:
   XUB3CxwMwG5A/YZa0gkc20HhVaRtPZ2Rse3BRAeq0lwMgJNG38CaWTJnvCRJrumy5+7VNhzUVHmc/gtKcbhLmA==:
   yNIbvF6ISkOaiheUL5lp+tnF9IKgrEIK+Iu/Pe1v0ApC+OKtR4CMExeHKAxKZXZdPMLIkVBwQ9YzeZndubLLEw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798382556; x=1798987356; i=lempert.fismus@web.de;
	bh=E0XO64mfyECgl9rfX/c5ilou75CsgiuU1lrJ1HUkIDU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=AnmAZtGynAy+uWZp6wWRqst3GOj6rECTC8iCDwpkGIO9R4PjJ4tF69a7RCV2Wdfk
	 QcecSPswLmxOH/EhUsE5w6SfjFzyNwqxaSRtL1ofSdp+o6fiCfckebfPpdmufCjVf
	 c/QZ3G/upBU3tNuTWKJswgv2PLC4uWgacu/HKMmxslfwYyHgBLraGkg9cG63+oS48
	 ijT8Dx9yML0ivtLzIZDDsf2LS0sgRTCKvxgYUyWFydok4sLqjnv2zsADGzQhDed2b
	 FrGnSkzQg7stUg8UVig5whcaKxrVj+4IpGb5tAGLhYCT/xd0vD4x32EyaA1JAAFkD
	 p3nQicTUiH2rs5eH6g==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MCXVX-1xZGcJ0xPf-009UU1 for
 <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 15:42:36 +0100
Message-ID: <375286d6-8732-42bd-aa92-13061a3d21d9@web.de>
Date: Sun, 27 Dec 2026 15:42:34 +0100
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-btrfs@vger.kernel.org
From: Finn <lempert.fismus@web.de>
Subject: [Feature request] btrfs: raid1: partial resync of a returning device
 based on generation
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:uvRKD3p8vaNegtMPKPe6tLtJENKcQp2E3GRqkMPh+zybAt4CMDX
 tb+Q9/p65+e+pmQRRs5XE2jD5P7B0WHqkSrXwW8tYEIXrp28krIF/DLIoFy1MgkKmMjlZF3
 c5ZfUHeYN798VTPwnnpyMgKlhYiLFSvfKnlRguZ8oWZdS8F+PI0pTOWHLZDxgBhUi9U960G
 Aw/Uo6LA/sO2X4jEWiQWA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:/xg+dGL6AeI=;0kFtjgl7KnsBMHREiUbj8jxH0Od
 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
 44m26hv5I5hBrtBJJBlac=

Hi,

I am a btrfs user, not a kernel developer. This is a feature request, not
a patch.

Use case
--------

I would like a btrfs raid1 to behave like mdadm with a bitmap: when a disk
that already belonged to the array comes back, it is simply re-added and
only the changes it missed are copied. If little has changed, that should
take minutes, not a pass over all data on the disk.

My setup: two 2 TB disks attached via USB, on top of device mapper, with
raid1 for data and metadata and 1.07 TiB used. Debian 13, kernel
6.12.122, btrfs-progs 6.14.

After one disk had dropped out and come back, I ran a scrub:

     Duration:         2:40:47
     Total to scrub:   2.14TiB
     Error summary:    super=3 verify=404 csum=461
       Corrected:      865
       Uncorrectable:  0

So everything was repaired, which is great. But if these errors are
counted per 4 KiB block, 2.14 TiB were read to fix less than 4 MiB.

When one raid1 device disappears for a short time and then comes back,
only a small part of its data is stale. md raid1 with a write-intent
bitmap resyncs just that part after a re-add. With btrfs, the way I know
to bring the device up to date is a scrub, which reads all allocated
extents on it.

Idea
----

Extent items already record a generation. If the last generation known to
be complete on the returning device is G, could scrub have a mode that
only processes extents which may have changed since G?

For example, a "minimum generation" argument for scrub, with everything
older being skipped. This might avoid the runtime cost and the on-disk
format change of a write-intent bitmap.

A real write-intent bitmap would be just as welcome. It could also cover
NODATACOW data. What matters to me is the fast resync, not how it is done.

Known problems
--------------

- NODATACOW overwrites and writes into preallocated extents do not update
   the generation of the extent item. For the latter, the generation of
   the csum tree leaves might help. Data without csums would have to be
   copied unconditionally from the good mirror, because scrub cannot tell
   that it is stale.

- G must be saved before the first commit after the device returns, as
   that commit updates its superblock.

- It cannot solve split brain, or the ambiguous generation case discussed
   in July 2026 in "[BUG] two raid consistency bugs". It would only be
   valid if the device was simply absent and never written separately.

- Chunks allocated while mounted degraded may still need a balance.

Questions
---------

1. Is a generation based partial scrub sound in principle, or is there a
    case that rules it out?
2. Would this be preferred over extending the write-intent bitmap that
    was proposed for RAID56 in 2022 [1]?
3. Is somebody already working on this, or would it make sense to track
    it as a project idea?

I cannot write or review the kernel code myself, but I can describe my
setup in more detail and test patches on non-critical data.

[1] https://lore.kernel.org/all/cover.1658726692.git.wqu@suse.com/

Thanks,
Finn
