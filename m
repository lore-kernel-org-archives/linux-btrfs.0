Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973335;
	b=hSfUTOpt76rYs+59LpWep8EU4trdCJUpsXpIL8mPSmiFDDN2RiuYTZtZ9y0Rd2MRy3pI
	 FtYjMo4zKSYdGQMgxXeByUiSPXZ8XcZnZgBRrTFVH1ijybiBkS6xr1equ2jKXsRq1FSMJ
	 tUappCs+0XiV7nin2w5Hj2Yt7RklDZvO8iCDc9/Mk8AwDLMcfP6ItjvFWyewuMqEgv3Ax
	 YBXkBV/SruyDhOosyYeqo+1VOje4MyvNCwfNGUCariQyUZSbx638AAD4Br1waEu18YD1/
	 w+fr8ZxvvTrVwV1p7xa5y0w40E61yMa9X2QrA/xm5lV7CiPE0VHwO6/0+EhUC/pKH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EWpMxw2OvhApfj36wwFlJHHQwcV4ksNLSN6AExnFBmE=;
	b=aPpVIyNH10W7Aq1I+KOGpXPs7MiXuCVhtXPV7RgC4Z8Nse8ya6/sKoNUecuUCPBU2pnb
	 i8Zzpn9euYSmtIDRcxJ+mc2m0Ug4E7mY46whPoKoSltwfxZ52HaB6oR65njcsfSbsnVk8
	 goB2BnXr6IwiqRdIjXroYjtgpczkmPXRcQV6QsaUIWlQHZNNt6OotBbAo9Hh7Nj8e3sUZ
	 NuHplrn46lIcQKKW2x0rFtJyxz3X7gNVBnJANcG1sdKPZlLLI5QsZ+NXwQY669heb0jhS
	 fPXczC7UfHpcHeUFtScYE8/3tfh0B4zBwOO/RN1luXVR1FmDoUSley744M4ZP2vEzvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=W+sQczRw;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D93B606A31A
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 21:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D93B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=W+sQczRw
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so722264f8f.1
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 13:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797973333; x=1798578133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWpMxw2OvhApfj36wwFlJHHQwcV4ksNLSN6AExnFBmE=;
        b=W+sQczRwJinPK6hYFlN/LJew6qoYo1VNHIuDlbjCQ/FTvOO/AEfUjLkFSWsexJ6qPm
         2gDJQSSw1KEFoK+jOakw0OAcTgmRVLuS9nyjodXA14c4lWyBdfpqT6d+nje6u6FgtJMg
         MHYiFfSix11GdK9ewa0UJcP8fNRb6u1FdusHljScrJLAJRQ6VoQ+GObfbfcGta42W3ev
         7+PYo5JCYkugd7MKOFn8C1DbULmRc1+yg+7KcE1Alwf8H2/Ths/RgoL6V/aX83udFWyO
         +oyt6Cw9UjuS/SwlORwG4Vu9j8VSq9whxZdc7BKzWzURKDuWbVJRq8qgclnle2mGMaFZ
         fcfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973333; x=1798578133;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWpMxw2OvhApfj36wwFlJHHQwcV4ksNLSN6AExnFBmE=;
        b=RFPt2TomX4Ue87y12QeRpr/Z9mUj434iunW31/7ppQsyO0oejPxOpj39249yxxAGHc
         SrKNWeE/32F3x2qPwfzLYKq8fwwzkZOhSVmq+aru9iR8dq/gTcZuTnrZy0yaS1y9LBLh
         0W98Ruvw958vGjiGP4PXZTPEBexJ8Jlnwl5UewnEp7YakcPTH1rPa5CACC6Xw6nWRX1o
         YgopJPfAMNWBTDaSbDLU/lJpW0DqNGPehE8mcyQ1/Iss0uEl8O3Ikijmp9a145j+4HgG
         pcC3fbDyigSaQLol7uLG47+62W9wAIxnwH5Zscf9yLNBQv0+qI6d+yqjrZySJmOyo+1u
         I+dg==
X-Forwarded-Encrypted: i=1; AL+hErE2xUqckAq+bzsME6XE1lVSuZ980Hn+Lnx0oUyYyyxRSOJfT/Vf+aPRBYQYXt9Qif81rsD35xQdys3oTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG14+q4uH0d8QuRy5gkobJtHTXmsupC7n0+n1L4ZMCKaHyec41j
	DYGdkR2Ki7W4CD3K5yx7QJPQz+gr8Uoz/GdZxZyj+v3m/WdD6U97HgOMHmd4rAIgiak=
X-Gm-Gg: AZFdTZfaxIU8nRNzrVprC1I2YCYSBLXHG5frvkOowcwmyugDbXSDme/xKHfhag08Exn
	/2v3jT+S8vflhLdjKp3yqpc1+Mb1AMmsjyaPL3IWD0LbPFmNX/B4wJWRPSgcNmstJSuTYhOD2gY
	M7zMdyVqY8eor3hIkPyHItTuTG/tip0mltrV32JoOmk4NatSVTDVkWlQO0lNB42jpz0V4rjeag+
	oXqzkE69u69wMNAAvsucdQMC4RWRzmPSaLsV3a1rtrC/gWGZXs24y2BiIUERmMw9HYZykH41ryx
	11R4+lfjQBvqrhJAXOpjyf9Pzr0jITkJK42KShsJgTOa+wXF9Do5hJkydWbPQUULDbOPkGHlHLU
	K1BLYbmCHKb7QG67Ktbq8pgXU/2iI2yy3iZoJP1iVqydSo0MvCfgFwBDJ+FF2cdEt9C+8nHOo92
	/O+9xlSiUyBV9G52HlsO7c3PuOD6YClTGvyOHHGPt49eq3x419vxXS/J2MEcmemxVOAoVtnNteS
	D6JrC8EkHdm98cmulUHfdbpuDiZhfZj0kPOVqrIT97G90TPN0UuWTKYv43plUKiC6ITQVQ9T33/
	KgC4n2iVa9QPPfoUCzeoijgTue78tchx4/OA4M1bFog=
X-Received: by 2002:a05:600c:6a90:b0:4bd:b9c9:550 with SMTP id 5b1f17b1804b1-4bdcf8bfdbfmr46215345e9.33.1797973333344;
        Tue, 22 Dec 2026 13:02:13 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm44188625ad.8.2026.12.22.13.02.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:02:12 -0800 (PST)
Message-ID: <bf850f1f-5b18-43f6-b32c-20a2dd41c500@suse.com>
Date: Wed, 23 Dec 2026 07:32:04 +1030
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
Subject: Re: [PATCH] btrfs: dev-replace: only advance the cursor after a
 complete chunk
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Filipe Manana <fdmanana@kernel.org>
References: <20261222094754.244112-1-caberliner@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261222094754.244112-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/22 20:17, Christoph Berliner 写道:
> [BUG]

Stop using this style unless it's a really complex bug.

> If a running replace is interrupted by an unmount or by a remount to
> read-only, the resumed replace can skip the rest of the chunk that was
> being copied. It then finishes without any error, but data in the
> skipped range is missing on the new device.


>This does not depend on the profile, raid1 is affected too.

This sentence doesn't seem to be of any value.

> 
> [CAUSE]
> scrub_enumerate_chunks() sets cursor_left to cursor_right after every
> call of scrub_chunk(), even if scrub_chunk() returned -ECANCELED in the
> middle of the chunk. If a transaction is committed after that, it writes
> this cursor to the replace item, and the resumed replace starts from
> there. In the case I traced, this commit came from deleting an unused
> block group during the remount.
> 
> This was fixed before, in commit 539f358a30d5 ("Btrfs: fix the
> dev-replace suspend sequence"). Later, commit 1a1a8b732c7e ("Btrfs: fix
> race setting block group back to RW mode during device replace") had to
> move the update up, before the block group is set back to RW mode. As a
> side effect the update now also comes before the check of the return
> value.
> 
> [FIX]
> Only move the cursor if scrub_chunk() returned 0. The update stays
> before btrfs_dec_block_group_ro().
> 
> If the copy was interrupted, cursor_left stays at the start of the
> chunk, and the resumed replace copies the whole chunk again. This does
> not bring back the race fixed by commit 1a1a8b732c7e: whether a write is
> duplicated to the target device does not depend on the cursor.
> 
> [TEST]
> The test triggers the bug on purpose: mount with nodiscard, start a
> replace, delete a large preallocated file, so that unused block groups
> have to be deleted, remount read-only in the middle of a data chunk,
> then unmount and mount again, or remount read-write.

If you can reproduce it easily, just provide a bash script or even 
convert it to a test case in fstests.

And in fact, this is way more straight than the old [BUG] section.

> After the resumed
> replace the data chunks of the old and the new device are compared. Runs
> with missing data on the new device:
> 
>                     unpatched  patched
>    raid0                 4/4      0/4
>    raid1                 4/4      0/4
>    raid1, nodatasum      4/4      0/4
>    raid5                 4/4      0/4
>    raid5, nodatasum      4/4      0/4
>    raid6                 3/3      0/3
>    raid6, nodatasum      3/3      0/3
> 
> Before the patch 68 to 276 MiB were missing on the new device, and the
> replace finished with 0 errors. A scrub finds and reports this for data
> with checksums, but with nodatasum it prints "no errors found". On raid1
> with nodatasum, all files still looked fine in 3 of the 4 runs, until
> the good device was removed: then 5 files had wrong content.
> 
> Fixes: 1a1a8b732c7e ("Btrfs: fix race setting block group back to RW mode during device replace")
> Assisted-by: Claude

Upstream no longer require this tag.

Although the code looks good to me, the commit message should be reworked.

> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
> Patch and tests were made with the help of an AI assistant (Claude),
> only in a VM (4K sectors, 64K stripes).
> 
> The numbers only show that the bug is real, not how often it happens in
> daily use: without a transaction commit after the interruption nothing is
> lost. Runs where the pool was too small for the test are not counted.
> 
> Not covered: stale parity after a raid5/6 replace (reported on 20
> December) is a separate problem. On zoned devices a resumed replace
> seems to skip block groups anyway, as TO_COPY is not set again.
> 
>   fs/btrfs/scrub.c | 14 ++++++++++----
>   1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index 1a721623813..e70e5b4be2b 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -2946,10 +2946,16 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
>   						      cache, found_key.offset))
>   			ro_set = 0;
>   
> -		down_write(&dev_replace->rwsem);
> -		dev_replace->cursor_left = dev_replace->cursor_right;
> -		dev_replace->item_needs_writeback = true;
> -		up_write(&dev_replace->rwsem);
> +		/*
> +		 * If the copy got interrupted, keep the cursor at the start of
> +		 * this chunk, so that a resumed replace copies all of it.
> +		 */
> +		if (!ret) {
> +			down_write(&dev_replace->rwsem);
> +			dev_replace->cursor_left = dev_replace->cursor_right;
> +			dev_replace->item_needs_writeback = true;
> +			up_write(&dev_replace->rwsem);
> +		}
>   
>   		if (ro_set)
>   			btrfs_dec_block_group_ro(cache);
> 
> base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f

