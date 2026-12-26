Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798266006;
	b=C9HCTOzwjUkhSL6OKNV8bSlSCVVEPCDnERAA/ZJagsMkwsOzsvFtHQSRX307ATOf6FRX
	 Qb0HSwhFS7M9eFXe+WCG6wnYw4b66NzIe0qrg/jqbjD72wO9refWr09FWG+Ew5UD8ezWC
	 pm+Xyh9zusqKvp3K76SSIGTXaour5qk62JXrkd2mzoUco7/PZTjQwDKQoKSROaaPoA8Om
	 In071V79xDI8CB7Z/9etIi8iF/3IGPMT4n7HITy/wXReMF49+FfljRGxDJij3PoA2qFXM
	 cCQLDb955OraI/Q9/reLd7Nk8pysrAUUibK9sts+IqxD1qLam9MKmus3iSW5QKKlS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=eorrwRBXF5feSdTKZPP1BDB+JZc3yKYb6l55l9XtDGo=;
	b=0fzKGtYe+694WvxavG60e2mtKUNFGwRzo8xZwcG5lecMag3SNq4cfW2olwqqD34XD6Wl
	 4fSx1qxQF8wjK7iA55FQUQNQQpH6+inyYZ/J5PlxkHnNdpAnaEYUa80ulr+ol4c3l7C1w
	 C1CcJs2XRaoKWNx8Vyj9PVQ+pqRg/a9zpsseKgcQ6NnfWCqa1M9tldaFP0/4FZ5olvTVX
	 ed95KbXuMgd8q0PIJUdgusICZioWcpm5+ptu7rM6EFt2T81qS7iKBBMvn2JfU23CZQc3A
	 7M/cwm7tRx0yc0N+Hp5E+LMA/0Zk4qXcC/cWNCr7aUEmHe8aGiR5OJSYPugIIx7hU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Usq3bBAq;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A48A606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 06:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A48A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Usq3bBAq
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1784268b3a.2
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 22:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798266006; x=1798870806; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eorrwRBXF5feSdTKZPP1BDB+JZc3yKYb6l55l9XtDGo=;
        b=Usq3bBAqAy1aST7zNm2fUdP5usoQeLvwmpiY78pB9Zmg5tyt7i5CX4K/kRbsWHghzb
         LbOS1Iw61PFb+x9q4b2roM4Q/SiVGUTmtB4HM6HYbETBKNRIMGcuV59n+2qoORM2dq43
         +F0RnGP/h4UsLLThSEi1ehG9cos+/9+c83KajxfyStNI8tLLmOeMcAgwavvBkh+edHCN
         Fm2pliH5ZODQSP0Ma/IASdFiEv0Tr5hxZ1plJiKSWQ4Jt9d9yQ9cukrd73ApkvO5h1aP
         FF0GfmqoX7symq0zrgNsZlgVHFF/NMAHOaXqzXjdq1BQbIiYNkStFDeDZZcCoWOZm4u0
         8okg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798266006; x=1798870806;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eorrwRBXF5feSdTKZPP1BDB+JZc3yKYb6l55l9XtDGo=;
        b=HdN9e7Q1OQ5I1o3XjNo6WVCI8WuKd457vXHwTNh0JIY3nVwmPqTMtMIjruInc9Z62u
         VrzuuAFXQ3veMy/M92A6iRLwOoIooc0Gb8Fjdt+1Lpbxyj0D2NyKc9dq4cGAQPahs6sQ
         aaGhZ1iWZQBt1pLbtYo4xI+3S5IfivNwUAiNHPcAnEgDYBrKCOIb76TRWAjBKKamjD/U
         rnuFwU+QjwnqZhPp9OuxNoZrty3mMY7mhJhOsHxSA0PalNoggZlN6jwpYR2C7LKkaD8F
         Tg7ssEH3ulW6ONbZlMmKao5XpQ/1dfm8r7VvPuxaP4h53TqZcnLoeS2OzJubymk94OTx
         a5cg==
X-Forwarded-Encrypted: i=1; AL+hErHis95MLw/rs8MdjOibCeYsnlrjDmOT9RdcSiotbuNzzyK8dOfGFygiLsD6VkPMsyuD2W7dRfBzHRJbQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzqU0zXgpmkTK14i8mgUTMuFwwOnsGHbSKTglYCvBr3YYfpzFE
	8wVVMdB4TysjBwJfGrhJaKOiYHJxAyFKfU7JRLIPKfB5iou6LN/4DtecouxDnoV3
X-Gm-Gg: AZFdTZfLiwavrdShySOxrW/GL04qApQuX9jhIOFx+sKRIeglxV3WT4V9PH7ILXKf7cK
	qDp/qHGooQd64bE3I4oIWzfqGPZ/y8fW6n8V1x7T9Mn7PpxbjZMtsSd/NwkzSyaCrP2jeRRwJgc
	u3IZGB+hje3g65N/YhwMkNSDbrCLTpNMhKpfuRdb5ASjUuaJe4HExgpUTiF2wMxz7iV6bpfmB7G
	XH95H1XwgjZXsaNAsjX6f4PQrveLGddQxVrL6Zo+BnI+FAHU/6GqTYnVef4/Mg1VyDpWOHRiX2/
	MwaX8c2+OGlSkl3HByWS1JROd/DAzluybe1EGhwPwEV2sAlucZY1/eTlIJUsmeNGA/R0BRWCDO+
	ASAFHV+3hbq2aCEtsQVQiTFFQxLPZO0uu2greWZwQrlIuXED9yeZn4an2O9vbim7HAVxUSnT4Js
	l4E9Is7MEbR0moJIHsybNnCQ9RIki29G7+xHLHdTs4F7rNzEWtTZ9iJ9YABNQpXVgetwAW5pa5L
	iDhCq0eS8hiwRgm4TQgywoShckamAY/vel5Ug0GTViykf1HR5ZWtktAukLywglTKG7mJbQQVZ66
	WweThbvMaudMIzdsKlZc4rZnCqrrEa1T/zMystBsnXr5opFID5J7ctp4Tg==
X-Received: by 2002:a17:90b:4ecd:b0:3bb:a3ae:9d1f with SMTP id 98e67ed59e1d1-3bbbb451699mr11666185a91.12.1798266005414;
        Fri, 25 Dec 2026 22:20:05 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3bbd176597dsm19451691a91.11.2026.12.25.22.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:20:04 -0800 (PST)
Date: Sat, 26 Dec 2026 11:19:58 +0500
Message-ID: <53e2c2dedb3db2a8dd4f4e2d05cd5976@gmail.com>
From: Umer Saleem <umer.saleem.lke@gmail.com>
Subject: Re: [PATCH 2/3] btrfs: scrub: do not rebuild healthy data stripes for
 replace -r
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
In-Reply-To: <20261225170154.784839-3-caberliner@gmail.com>
References: <20261225170154.784839-1-caberliner@gmail.com>
	<20261225170154.784839-3-caberliner@gmail.com>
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

Hi Christoph,

There is another path where the avoid check is skipped, for RAID stripe
tree chunks. In scrub_submit_initial_read():

	if (btrfs_need_stripe_tree_update(fs_info, stripe->bg->flags)) {
		scrub_submit_extent_sector_read(stripe);
		return;
	}
	...
	if (scrub_should_avoid_dev(sctx, stripe->dev)) {

scrub_submit_extent_sector_read() starts from a fixed
mirror = stripe->mirror_num and passes it to btrfs_map_block() for each
extent. With a non-zero mirror_num, map_blocks_raid1() and
map_blocks_raid10() take the mirror_num shortcut and do not call
find_live_mirror(), so dev-replace avoidance does not happen there.
RST data chunks can use RAID1 or RAID10, so replace -r on an RST
filesystem still reads srcdev for those stripes.

Should scrub_should_avoid_dev() be called in the extent-sector read path
as well (stripe->sctx is available), or is this handled somewhere I
missed?

Thanks,
Umer
