Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635155;
	b=mKofppbrnJ4jObq50ZmyhziftWKpP1XfQZkezUmX5pqlZO4yu+WdL0jncj6J15XxmBGd
	 S4yRs3ynNIjxE3RQtfKJBijE6yVM50+jGC1Uemea/d/GVZJo1Tyz8QbTiHdGWPrNU8VDF
	 F1z28X+Iw+Spbdsm5hMxBxvIgkksV14wn/H8hHJRnmFShuP5AsNirjV6o9rmB9LyVH9UO
	 5skGjWdk8qE0Cj4Ct2rVpAU0tVBZU/DuzSWiFxiod6fYs6pfY0uEWb/N+5Hfyi/UrRYC7
	 mnI4B0EF/S1F1TIc4RY4qN8S0G0WPt0jMhoRKmtxaryQoxfW5e9nTP21WnlJRMb4DnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YHozm7ejRVRUBbwKUFnMzmTImPQP8VPtgm1v8Voehjc=;
	b=JGNtWfEHHFljgWnyD2ip/mh7rd1IW4Ajh0bgmJCH7Uw8Cq6elG4Vn5Pk0ISY8AXtaTPO
	 ZqfhvqaMqCDmI5QZD63hr0HQPK6Z38Uq84cNNNgD68/1E8pxSSkI99/+0k9PG33Fyp/Wy
	 ICbvdUiYtVGMY0+gY7KaXcEKC8YULEK+XzqUkfdaOQi/yp0XGl1BKNg0+3tSnQm+SI+ur
	 a0E4gMuMv3ItgHlul7o0p793iLmOXt7aUTkl3Ntasl2FoLTrVoXsofGVL+KBOiEV2stbt
	 TT6nbYrOT2wLRfGRgWv5yTA3TURVQGVxZFZN9QR5dgl7NCxc4Ly4mkWX1cUbZ2L9M1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DDbqF+dz;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C25B606A33F
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 23:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C25B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DDbqF+dz
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso497239f8f.3
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 15:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797635154; x=1798239954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YHozm7ejRVRUBbwKUFnMzmTImPQP8VPtgm1v8Voehjc=;
        b=DDbqF+dzXReLJ/3KBNlcWsI8cW7e6Z2a/pU2EYG1D+R0O8lFO33mzm+waSN9hUx2HK
         mdBaNw63eXC3IxRcWwroYyn5JD/A1SHzjvq3vop0RjpG5iaSUeQbyh2vVY1at3YXkvBB
         kNcrqZkjrKH3QpfTKO21SyynKLqbQ49GRhU9bsrzTWF5l1mC0476A15hU3emma/TegVD
         41EwZYJuUpoFRue3l5jP4wvAuQ7WPDitTk3nFp8cat4N1Vpw/1Y/erDSseY4qcKmaSa/
         sElwLWh+uif9ebNzctdQVbVeRatzF9eD41OqyXLZbG5VSDjwx8rNyMlg9miEHQxU1Y9A
         ZS9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635154; x=1798239954;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHozm7ejRVRUBbwKUFnMzmTImPQP8VPtgm1v8Voehjc=;
        b=e0Z0aIE/trggJvJ2kUTy+zJtkidT/CWSVGGXHs8uNWCgupycas8Km1MhpF0HANK6Oe
         2VNJtzxWaM01UShy+RdjXlgmdl0eOO8+Ho6OBnVxi8hCxtfS9v8PdYsmDbw26wAgptlw
         c4iZK6zOu8JzCevo106kwbZSU625TsDZ5UygGjpD+cWHh9X5oWDHL/ABPm+Ee5PyUwAA
         QWZYbjj0EAfEQjWH8zTkl7/il+j6H96i8d7P6XQ6C4U6zp22TV89pcyNJEmqM09F466H
         lj8CoViQDWUFYwM1Ds+DwaHyDMxzXu/mkBro/vZqvHB1weRyq+hTh8GlDkAyd/U2Eet7
         X0Dw==
X-Forwarded-Encrypted: i=1; AL+hErGS/BWgkgIVktRlFoOYa0lpJnngTAjoeTgEzPKQCF8rMJFtu/LuBu2Ub6KiTq5GV9koihxAAYuCAjt8Tw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnNJGgjqwD5mgfnYWo97H0zWTHKzFkYJcEdMuKXVnceT5tX4Jo
	Qi2pR2tGpR3P0+WT9yLHxapTutpsXEZGrXncYavIiMAgkhaEDx5CLYMED/hmqoafe2M=
X-Gm-Gg: AZFdTZcPxngH5F6Ka7+0xZdX8Bo1jeSL3ESzi+Nl8hJp7/ZIL5g+GnGd5wGAG374Ogi
	UgR8biPd9RPszuAR64juFcXNmy67V0LAgvKVcjQte/KckBHMSz89rWsshn8uP7OJUDE1IqtkfJ7
	ODAIEnI92P/sxg6eQLEUWgoKBiuPVanp6OZflBUG5bX7IXKv01nM/WRv76DEUBq343zskQqDbOs
	VECfZxZuHlXlxrUBzrM4/uE/P+hG23SnMBcSFRxyTlh1GLSlZSavxzyatq4MPbmlPulHxFtdW6t
	W2DcwdOn8t+GDT5n0XL70KxKNXoNushcqmVLANFxTPXDHIM78nNoNuT22Ud/XNFWFhZCJ+J2JJp
	D5kZDFlerJotVxxmImI1HpGDP+VgUrDefPf41KJFQ8ob0IJSy7zK4f9Zpq+6MKJHRX80ZR1aQj0
	z+oFL91Cimqma+xfn9jwxiZBB6IaTklQ3xp2zpYYJqUZjmNNnBYHwJuii8VDBvfUrn28cX4kAoi
	qkIe5rkxyN72KUckSv11Y7WC6fOVxDGkae69rI1NOgd5gg37/AZBAQQg5fPhN8H0hSGI/wogX+w
	49RXnKGtwfKtz8+82Dq64UNKSKVcgeTz4CWr3q5w
X-Received: by 2002:a05:600c:4e0e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bda5f3fea7mr69643155e9.9.1797635153747;
        Fri, 18 Dec 2026 15:05:53 -0800 (PST)
Received: from [10.42.128.207] ([194.5.48.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060c697sm213640a91.3.2026.12.18.15.05.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:05:52 -0800 (PST)
Message-ID: <d50149ba-241a-4a46-a7af-2e8cf6021bc4@suse.com>
Date: Sat, 19 Dec 2026 09:35:47 +1030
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
Subject: Re: [PATCH] btrfs: account freed device extents in free_chunk_space
 at commit
To: Martin Pohlack <mpohlack@amazon.de>, linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com, mason@kernel.org
References: <20261218213452.3398141-1-mpohlack@amazon.de>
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
In-Reply-To: <20261218213452.3398141-1-mpohlack@amazon.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/19 08:04, Martin Pohlack 写道:
> btrfs_remove_dev_extents() added the freed length to free_chunk_space
> immediately, but chunk allocation searches the commit root of the device
> tree, which still holds the extent until the transaction commits. The
> counter therefore overstated allocatable space and fed
> btrfs_can_overcommit(). Accumulate the freed bytes in the transaction and
> add them in btrfs_commit_device_sizes(), after the commit roots switch.
> 
> Add a sanity test for the invariant.
> 
> Signed-off-by: Martin Pohlack <mpohlack@amazon.de>
> ---
>   fs/btrfs/Makefile                      |   2 +-
>   fs/btrfs/tests/btrfs-tests.c           |   3 +
>   fs/btrfs/tests/btrfs-tests.h           |   1 +
>   fs/btrfs/tests/freed-devextent-tests.c | 186 +++++++++++++++++++++++++
>   fs/btrfs/transaction.h                 |   2 +
>   fs/btrfs/volumes.c                     |   9 +-
>   6 files changed, 201 insertions(+), 2 deletions(-)

You're doing the same thing as your co-worker, without even checking the 
mailing list:

https://lore.kernel.org/linux-btrfs/CAL3q7H59Jijkdh7S8Des8Dzbe7fQq0U1ctq-C9mOUGc+_zU1Fw@mail.gmail.com/T/#u

I strongly doubt if you really have put any time even considering other 
solutions.

Just stop if you do not really understand what you're doing and fully 
rely on LLM.
