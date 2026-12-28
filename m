Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425320;
	b=VZ4fbBT+g8qVE0DwlQJlUcW79iAh8lFt8Z3Jru86in/ZTZY6Bld75FIDq4H/fMaogMDY
	 dhTr5oAbAP2mOB9Swpy4RjSRRywOR/CUlIyRDfOUaPd1ptvi88RnKcIGK2OGriHI4U0nU
	 YR+YuIkfuKMFkWtuXdOiXHsl+zxVws/gm3hCZWR4PNLBYy0WOsfgu+++tygblFFKJYsFg
	 SEqXJoUrQfT0wNHMXDZtn5srfFtLL9KX8yanPfEo7ORYJb+UH2VD1LISp33ltmwTPg2yW
	 SFzo5vJFtOpm4A4BwxEkbkITUlWLvIa/RDOQj94jGv2CxMPaywTjt5PTVRjAt8ZTcTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425320;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k6dmEctt2MBWz6VgGuCl1pm1wdC4y1J6lCjgt6r7NS8=;
	b=guRi0N8+44ycEz6S3LZ1Bxkq0kHyv+D7xMNiV+/L+rJuLB28zRkP/ZpGa3OoO43A8aTJ
	 9UF8YZ8tQ/PEvtzBznWmCoGKcR0X8BrRhVIIillxJ1LSBwbQy9/v3uEfHAHrwLAyUVHXS
	 ctYfvalWLhy1cchs0T8E+jvuqF492lZxVAEoOueXpxNettvTQ5Vof3/o1/QozI27WC7EF
	 o7JF5B9CuP/DCpT8/wRwQIb/bsI+R2j6Bv+gyd6TTo5T7zKS+gq8245NOq51lxAY/YJ3F
	 EhCCjwPwZFxggpa7ky1yrlFkfqqmT1ldadlHIB/WjwDsR/4jnyxg4cPPI3yQOAsLdLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=eo6LiKDc;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F37B1606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 02:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F37B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=eo6LiKDc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798425316; x=1798684516;
	bh=k6dmEctt2MBWz6VgGuCl1pm1wdC4y1J6lCjgt6r7NS8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=eo6LiKDcQUjT+sDq9RbPk3g37VOnXHmM+QHiOiWKGoViXJy21ZZH9rrdzOsGaRWr0
	 da+3fvJec3N+skKe7SDqFZSWSuRA2hrz+vbkQMGF6H8X+J/lyLiyq1mKmMt8u4iBBS
	 2FwddudhcaNAzTqehjXwwhVsB2/WhoU6NwdOPdECCnRTGbVzsJmL7/Wru9DYVLQxU6
	 d3+wMuS+mP9jkFX6JkoTY/5B6uN90O6UQ3BtgUQZ4feJsjeTEqPnHShxc/MxQwcYBb
	 9CDhGZusimoJFx0DU/HidUUggEQI9UOOHfZ1/gN20LeGvHqDGgQAkXwZrcaQFSJwhk
	 IIyDjBDFsFp3g==
X-Pm-Submission-Id: 4jyL6C5tVGz2ScNc
From: Miroslav Cimerman <mc@raidlab.org>
To: lempert.fismus@web.de
Cc: linux-btrfs@vger.kernel.org,
	zhangboyang.id@gmail.com
Subject: Re: [RFC PATCH] btrfs: [draft] fix raid1 fsync durability loss when one mirror temporarily offline followed by an unclean unmount
Date: Mon, 28 Dec 2026 02:34:03 +0000
Message-ID: <20261228023403.2699989-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e3c559d4-a490-43f7-a032-a862d0c92e23@web.de>
References: <e3c559d4-a490-43f7-a032-a862d0c92e23@web.de>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hi,=0D
=0D
<lempert.fismus@web.de> wrote:=0D
=0D
> Is a fix for this wanted, for example requiring the log superblock on=0D
> all present devices and falling back to a transaction commit=0D
> otherwise? I can test patches.=0D
=0D
this looks like the same bug that I sent a patch for recently [1]. Could=0D
you test it?=0D
=0D
Also, Sashiko found two cases that the patch does not cover [2]:=0D
=0D
- a device disappears while the filesystem is mounted=0D
- a device is missing at a degraded mount and is back at the next one=0D
=0D
I plan on sending a v2 in a few days that addresses these points as=0D
well.=0D
=0D
[1] https://lore.kernel.org/linux-btrfs/20261227024106.2931963-1-mc@raidlab=
.org/=0D
[2] https://sashiko.dev/#/patchset/20261227024106.2931963-1-mc@raidlab.org=
=0D
=0D
Miroslav=0D
