Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797824296;
	b=A9Jj4jdWuvC6AVD2IkT3aBGKOtm9o86pfaPKHkTsLoCi+qek1ur7D+C53FoJc9fbslSP
	 6svAgcqC0o+CcS1n1lho62aa5Z/nB3W0gyrioNXYYKDh6dhINZfw3/6TfPym62xFc58j4
	 oZN4OxOFo0F9FQzjUg0HmiP4gLvmtlLNYPCZJvuLgT4WYL4gqV9JqayRd/3Buvs+mk+xu
	 dybaTnVIjWnbsKthXCsgFqHMl7BxY+31UbolSc4aDZ+ltofJJuJrGqjI2LtTJ4uanSABn
	 v2tSasIlqM79HGoXRPsxLwK6IC4NUzGdWyrwTBa6+08x22V+Rd5isWGTpJS7fV2NHaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=Be641wxKhRfTL/yIvCHexBjPc9HE3SAK3CmHcRgXn18=;
	b=Iw824EVO0IIwZNSmMSNo6tCKb8ctl91B861DjhBwuyQLASwUVtZoa+gNKBlh+oynkgG2
	 KnHvcTINM6SNNIeGITYnv4lWOjy4x6/Fw3EIw6Qp5PvuHcjq979y2ObsVO5JM0OHDPJNp
	 DMO1ml3OA+CjSoq1d3zDXabKWG8a8MUJBY5dBhNuAYnHAnbMFf2Dc8jPlTy9FbDR65L7N
	 q0oWbTA+Y03qsn3YTOWWKqKIcZ4tOvxY8PYDGpUgnB1jG7Kvri3mvuzgn7cCBvqwyC5e4
	 VWH0L0XIYgA/2vByZ2+MPolV2gH9z3TYJs93N3/XffurPpFFx2dJjeHAvCSS/vhowwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXjvalf0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D63606A332
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 03:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D63606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXjvalf0
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so37457207b3.2
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 19:38:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797824295; cv=none;
        d=google.com; s=arc-20260327;
        b=Fya8ki//WH2yTiyGDBUh96Ytxsz3KFH5ytGClWSJP+DgC1DcmJ8d2a4yFRYfYsguUA
         h9kWxiBFl2C7ySS3KvzPkAASSrPW22JkEAWQKNuF+xxT9oprnjkWt6JvIp2SJIhttKwN
         9hrTnI8FOzjHLU+A5GFOVsoerxGNOlkSPflf2FCBu5Dx87yt75BhJzyCd4Fcuvm+vUEW
         hor61Am12aFg9Lv4ixZkwxw0q5ERD44iWfuCxR2OPu909BO/yu9C/BjoE7jZTDv7jSR/
         hC1IeItCJ0FhRjEYSxAmXuAh8gXQkMP4ycAAzNrsDzuIIRRKqjo4CllM41z11jU6I7iA
         uymQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Be641wxKhRfTL/yIvCHexBjPc9HE3SAK3CmHcRgXn18=;
        fh=IOI3BSFtc4S+mY5yRaEOyEQVEbaexZFmwOG7FNW1hpE=;
        b=Q4LxBucOvYTimrPpt7wxFsMWV7k4VuO86+oaRK/1P3aUhBvyUh+XbQzBYIBTZI42c+
         LlHQAjbz6aOe98opoC/VKLR69xshFRaVpVB06y0q1O+0MkI0LMMuz8SIwOwe5YRY0tRh
         LE6E+HY9ONlA3hMYzefmU3J51SIEL4ZCJ8+8eTmeikkoaY1yUCUAdJ8/w9FW4I/KTSS7
         Ulus5MFxlYq8yZ35YSNEyDZ/JEtPatMzMCypwxXdMUp3MVemU5PUgjxTMncozC0Q4QkQ
         66BEp0hcv3DWFdY0NNBRn3PeURd/sSAXBNb6dmeQ1hK10yer/FTqZJHXAuQFHII9/bk8
         ZlHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797824295; x=1798429095; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Be641wxKhRfTL/yIvCHexBjPc9HE3SAK3CmHcRgXn18=;
        b=EXjvalf0PaTgQ6wf0G8f+KHfRlWdKA2HFeur2J46ehKxu69v+Z6ALWK13xWy3YLOul
         JdIBhYI5LFQVHBI4lLseuvpii/9J8dHEqhLlNSzN6rOh1urG5oyQswLi77cgFI6Vss4c
         A+xsuESsjNanlQJaHut0JRuqdZjT+UjfUVeVmUyqNyWI/gGhawcXtC9s7bb+Ws38sHu0
         s7i2UvJnKtgYc1LdnO0uFxSC5hwto1m2KTW+gWm+xO38fOXZiJbkefhX5CoBGpi70vOj
         tBJyCzvYB8N33F2gCVXl21m3irFoD8otA6P8MTdOzxmOXbi/X8Dp/JVS/ONqQLkRw566
         h/LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824295; x=1798429095;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Be641wxKhRfTL/yIvCHexBjPc9HE3SAK3CmHcRgXn18=;
        b=RFmF4aUWMpPXHchGKQ+R3gDOTb87Ot3S+zkMKBwIdakajUcJoVRx1p3eX31C05SZyv
         qeQsvukqP+Ewh4E414HwTlVSWVJyHRcunIXVR++EXum3Jo3J2e8qAsWzwBMfRo8UnPE9
         dwLiyQDv2De6HS/TnM2g4QXeTN5UzjaT/ShN8ye659pZRotis0Md/7KU0cFvQmSzJDHE
         QW/MVp4i4HwMxEX+Z9KwSobHvO+liWQ5LEg+6wplz9vhgmUMxdD+dl7sG0Ov8o2zkK5r
         +slH2LjtAcccd4RH4wzwjhwz9ycHw5EUi3JHFHKLmvQ0SgPYI8qOH0uuvfLg6csiEeMH
         sN0A==
X-Gm-Message-State: AB4q+uHv9238Cof7CSLcfnInNLAxV9wWGJxT5oUPpodUXHp7DYzQR+Nt
	r3yT3Z8Sh3jKQ8D6f4391k2p64p7KpbFcB7sm8/IPRKtTxhEckV4QXizKr2LyUp5oDA7HZMnbp6
	OU6RBILvXNOCx/JX/64q+btX9SBK2biriuX+vix0=
X-Gm-Gg: AZFdTZc6hv7Q4CT+N0XSLCJIGeASQvcOgynBk5Y0hS6iUntDXc6ZrgKVkQLsXgRYha+
	79LzNUF0y7zohrg0kqfCTxYSnsiW57HNbvKewpuE48rRgzjONAS758Awh94k1piHwX601GqMIRJ
	FKZ6xueSf8TWfH//QvRlb7ElYsn5vVEitfu0E0RiGx6FeSl2TQ727XMD+xiossS17d0WcqDnf1g
	OmMd4IzJ5ikMFmALa0gKZC8o7QV1JuQPRX/athHVyAV6B5pjbAqyeCIi5bJdfdmpT3Qb5fY1Dkb
	Xz/+RFbYZ2Y4YTm8OhPBfZizdiOz0Uhtuh+d1w6X86EqDc/zvZzpwsKsIKLA4k2jFnZgInnx/oo
	4uXUH5oKZskr7OAEqEgffSxUI9oSdCCtpCesVi/2iiduw82mst64E39xsyoLl0rOSCA1OjBDG9y
	ciVil17uSPuOFoLQ==
X-Received: by 2002:a05:690c:31d:b0:8b9:335:6213 with SMTP id
 00721157ae682-8b90335684bmr4053047b3.10.1797824294561; Sun, 20 Dec 2026
 19:38:14 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Harshal Borate <harshalborate42@gmail.com>
Date: Mon, 21 Dec 2026 09:08:03 +0530
X-Gm-Features: Aa3M54rFiSasUPa_psvAdoI7JKSJW6fnN7uRIl_pHsCBzwGWeBsEpaPaZzhllbg
Message-ID: <CAA+f1uDDpZ0SY=xgRUPTQR1ra87upAeYdTfQzZNFKqbdLypTmA@mail.gmail.com>
Subject: =?UTF-8?Q?Lost_btrfs_superblock_after_interrupted_partition_re?=
	=?UTF-8?Q?size_=E2=80=94_recovery_help_needed?=
To: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I lost my btrfs superblock after an interrupted KDE Partition Manager
move/resize operation on Fedora. All standard recovery tools fail at
"read superblock error." Dense btrfs tree-block signatures were found
throughout the partition via grep, suggesting metadata is physically
present. No backup exists. Looking for guidance on manual superblock
reconstruction or any other recovery path.

Partition: /dev/nvme0n1p8, correctly sized at 195,421,011,968 bytes
(182GiB) post-resize

Sequence of events:
- KDE Partition Manager move/resize operation reported "Success" for
the data copy
- Post-move btrfs check verification step failed: "No valid Btrfs found"

Diagnostics run:
- btrfs check --readonly -s 1: "No valid Btrfs found" (SB copy 1,
bytenr 67108864)
- btrfs check --readonly -s 2: "ERROR: superblock bytenr 274877906944
is larger than device size 195421011968"
- btrfs rescue super-recover -v: "No valid Btrfs found"
- btrfs-find-root -a: "No valid Btrfs found... ERROR: open ctree failed"
- btrfs rescue chunk-recover -v: "read super block error, recover
prepare error, Chunk tree recovery failed"
- grep -a -b -o '_BHRfS_M' /dev/nvme0n1p8: dense hits throughout the
partition (hundreds of thousands of matches)

Any guidance would be greatly appreciated.

Thanks,
Harshal
