Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693390;
	b=EX88pXnuTtXFhnaUstjApj66RZbgItOQibB8fujxZ+mffCzrCHhcsRXj5pmQEmLGcJZC
	 ICUQ/G8C5qJuv+dwsdqjsovlWkhi7SWQ8z7I0Kkj0CLBGH3grTzxPzit5uohkJe/r99py
	 Fq7gQc3oMfQbqcBnmOZD0L028Kg/v2qiwyVQlgWhZ2V6g9oxsSUTRNjTAoBrkfBoBNYYR
	 Q7RWhpyRsiJx96l9slF9C+cTDdS2Ewz7P1Si+WplQLxso3jJARhwdY2ZPuTavxOE8eojb
	 QoCNnsQed8eyw7Q7E7dmqrkso3iw2ID00iDmgFubt8+Sw3Wcsimh86S9UG1PZGkLy4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693390;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=b/O3t3HhPm95Kcx71t916kEYyVzTUiWzbFBEh82AJzU=;
	b=ER+10/YsXaS+PL/vRwAas3kR2+qFKv1UAQxL3OOtJ+4dLZ4bGyk4LA4+f09aTINGf/zh
	 I2ITXVgBSWJUUpSgo3KBAgU3ECa8O1HXpbGOJqTSN9PBFDTWe6LS0aWa28sb8sFBtxD6N
	 YdS/g1C1jiWYvwgzJOWm8tkt9L5vuMc2IiBfdPdfAHxRDHxYOl8zLfXfYNrm40yOvMWON
	 qxcOjwZlqnBElIHhEjA93SsCF/ncBepO1cVJEH0hzXA58yM54ZV8yKhimg28u+8wVSheT
	 Rwa0I4/2Y9ktXtT1FAdMAQleWzL3oBgg5YsPN8oJHfsMo2cDi7i/VRTyQNl//dVggew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gFlJMBgl;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460EC606A32D;
	Tue,  8 Dec 2026 01:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gFlJMBgl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796693387; x=1796952587;
	bh=b/O3t3HhPm95Kcx71t916kEYyVzTUiWzbFBEh82AJzU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gFlJMBglJYCmlYMSaNpy83y3QbDyHSomPwuFwiejx08mfeaqluHGXcfbLK06y/aYD
	 Cj8XFTODDjd6jmpjjjSrHgNhlQ9+6wMe/F4kzwBGXbLGrlLsR9bue1ysPUh0mc7OLK
	 Ff9b1wX08MJ9Y6xaFFLv6anO7uii59xEM2mCgt0Nqf280slWGHGLN49crgBaNuj7/p
	 f5ieOe97GP4NywPEesGgZDv4S1L5srmfoYdQ48l9bk/Xu6P4x+uGum9zM32wOQDh+l
	 S9ZEWYlOfWTiirrEkuAZAZxZ6zN8/y16N7rTEkn/FUl2TJ/KIkU7dFOdIFRUWKD/5m
	 uGB3Jd59Hn1Ig==
Date: Tue, 08 Dec 2026 01:29:40 +0000
To: Filipe Manana <fdmanana@kernel.org>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>
Subject: Re: [PATCH v2 2/3] btrfs: test that a reflink starting with a hole keeps nbytes right
Message-ID: <179669337398.406500.434318682562689426.b4-reply@b4>
In-Reply-To: <CAL3q7H7SZEH2k-ye0YBiHtDj3AZ_Q=foPn=ag9Hnwam++Y3qAw@mail.gmail.com>
References: <20261206-btrfs-dio-cow-rewrite-v2-0-0cf467e5a845@proton.me> <20261206-btrfs-dio-cow-rewrite-v2-2-0cf467e5a845@proton.me> <CAL3q7H7SZEH2k-ye0YBiHtDj3AZ_Q=foPn=ag9Hnwam++Y3qAw@mail.gmail.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: cdbd2a591215a4f8476ed8b872e770681335c33e
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Filipe,

On Sun, Dec 06, 2026 at 09:53:48PM +0000, Filipe Manana wrote:
> > +_scratch_unmount
> > +_scratch_mount
> _scratch_cycle_mount

Done in v3, here and in the other two tests.

> Also, why is this test btrfs specific? I don't see why this test
> cannot be in the generic group instead.

There is no reason.  It only needs reflink and stat, so v3 moves it to
generic/819.  Sashiko suggested enabling no-holes at mkfs time, which a
generic test can't do, but the default mkfs options have included
no-holes on btrfs since btrfs-progs 5.15.  Reproducing the bug requires
no-holes: without it, the source has a hole extent item, every round
of btrfs_replace_file_extents() inserts that item, and nbytes stays
correct.

> Don't forget Sashiko's review points, either.

v3 syncs before the reflink, so the test does not rely on a
transaction commit that happens by chance.  It also creates 32768
extents, so that dropping them takes several transactions even with
64 KiB nodes.

v3 is here:

  https://patch.msgid.link/20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38=
@proton.me

Thanks,
Ernest

