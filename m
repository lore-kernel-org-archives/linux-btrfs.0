Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418606;
	b=lsnUVMFJzNHcHzMnLC8M6wBktOnDmaMbVMNW6+UQm6g+Ur4lmFQsSRP6OF4hI3uWP7RW
	 h2mM3NRUrsugUx+d9B3bCxlD/dyTPMT71Cj7R9Sn9VrDOocuMHrRS7pTjrDCFYyiRQto/
	 7yZc5T09yut4vDl/aQ3rdkheSXCLHfD/bjtFYVNRueXKOR1GkDedfrSe8T4I0bkuzgc2c
	 IV/CMaGzkqf0wfpiHiJ6/zoY2HcMtKJipNKQORCX2oxAuoVOOeTbheRzVbKiLJzhAnkxX
	 ru3KptTQU71BDy9tjHJVWIhoLRwisyCUNBsBUEU2/OBDiShk8ivyCk+wtFP/A0FhKTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=o0f7nPCaxK7FULiaE2AGYbnpT7g9fR6PSKo0BuaC0SE=;
	b=ZyguYSBXflFaPIgTNA0Ga4DYUdd4GTc1d3HEzfpoH1knCqXbW5DMJRX4hnlfVXI4gQHa
	 bLO18FJSQ+u7mhptFgeFjs3AVu177IC9qEkcfiVd49XfZivum3zeYr9CxFLGm3TlNRG92
	 QZY+l1ea9afJOzcKgNWf1l/5g+dIRtVAzo1izup/bAJsy+WTPWyrnM6aojU0HK3uQnedx
	 peWNXB/f+zzrYGlYldM492cV5j7KzGrBczMgpdWETokCb+RFaxsQaYxqYX+YC/oSOqDXU
	 cvn4or3zLg/UHpUAXPyK2MWTjQ66JNXgbeYoawighZ715VM8kPNKVE/uXt2fc/nimzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bSWPegle;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC9A606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 21:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC9A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bSWPegle
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1547385a12.2
        for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 13:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796418605; x=1797023405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0f7nPCaxK7FULiaE2AGYbnpT7g9fR6PSKo0BuaC0SE=;
        b=bSWPegleskWndiDyBpl/WQ+CO/sJTDVoFLlountepAuTHc5Xdm8AZQjW7pmQEtoGDT
         83IUFXaxh+qUssHVgPeIRfb2Z5JXZkuj4F0flNuGall1Ehmir7z+9iTgcPGVl91/6+EN
         MmI3mAFYXOx69GzZQXyDB6XBit0VC7NlswAXNFXHiCmoZ0w7133mwLqlE6XR4VitBPHh
         gxXzfQMEmu+NIQ9+/SVqHKx+NKNkMngyxfN2X0I79q4ELp+xwLvTOC49Q8k07ENvWn8M
         8/GX6Y0buqK03lFrxE9ZZaJXOWpPEx/RTMoGMboA3oWsPyMSLV/vB/2rR7Rset7Ay2Js
         X3jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418605; x=1797023405;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0f7nPCaxK7FULiaE2AGYbnpT7g9fR6PSKo0BuaC0SE=;
        b=oufYRqKMguc/8DrA50NTl+Ek/CLXEQmR4XmLgzBswhHXj5nQYdmYDvBF2x6l+mYBH9
         MqA/KgjJmg2UEmkSK+JwduDgFJjFqyDlbdukglEzs00fyJbR32zigAfXAG1K9JK/c8gG
         lLgMqVFBK7FTRHPAMehsfJ8wwOjsaXlI4QzsE8AL4jvg8+Kr99aM0PeacaajIpiBQru5
         JasNPdb+TTyprpQv3DeGjhngTvVpmbVMUWRgPMlF53qmqV1HiHRFVLdJ/k/pT5YZGbMk
         QUICeTnzY1/ffmFJVKerN92QRTi6ST+drwQi5qgYyVVKgF1dNlPYdd49UIAqdOlpgEHV
         xq0A==
X-Forwarded-Encrypted: i=1; AL+hErHAN3Cm6ceMSLuNU8WC7GlV2aH0P1AgToi693pZTIbzh+riFL6LT+xORAzFwBmTFeoOoYwyxDcJumyXew==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8mBN0UJOy9knKGnVkltVx/dSCkaVOhsv0wcaRakFP1jAdcF0Y
	NZNOHP2380rDaQ4ZVJbWPNmMDasgjhmDABuT9oYqJAkvAacWe+HuZsnnJGe11HSFqD4=
X-Gm-Gg: AZFdTZeusQUaQ5Gf1lQL5sawey6gN/GFTA7kKkH+TdF6+RGzxDHy/DKiKbNgQcGXqra
	mGbnq3AFL3mZ0nPYH8VsE34S9kwfkeJIp1d7gogKog1gIYvySrnwEKUno57jNUkSeFSDpfaYKJq
	OYje5arZPCMVqKUApa/X4yOM2xFp2Js4b3ZW2AqbOKifcv+9/Q6ROSz5236ChfaNP2l4IDICeJj
	2bwljqNyffmo7z75WHdkLIUZLEa6dBKVkvYPZ6zb9d2LBQN425QmYhXSAZTjrD21MdXROKHzbqa
	624R73forIkJwWadJIWaTFNHXNVric47BySnlOGAggrzOBuuXFeaZ04z5hcoSP4bTRYeky0mZo6
	lZtmgyjRf8z4xDpBhIBty9AFJa132amcyCmN5B9QnrGqJv4+RupWFc/uIs7lL4TMhWCd5U0+0b2
	U+fx1R48bsCnJTTzV0cLR47Q0l+x+E1IfE7hOOeNb+UW7P9TwbAe7SO3Gm4qJ6Urv43BrjGhAWG
	nQWH0h1untvWBZ+olSsDY1e9Pn2HA1YV8tbRha5oCDUz9gsceeeoTFBQggBTVn+ry50hqEAd7fu
	gwjigDugEJblrzkDEwEM
X-Received: by 2002:a05:6402:51d2:b0:6b5:8695:f839 with SMTP id 4fb4d7f45d1cf-6bcc163a952mr2120143a12.45.1796418604496;
        Fri, 04 Dec 2026 13:10:04 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc55a47sm5680989a91.13.2026.12.04.13.10.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 13:10:03 -0800 (PST)
Message-ID: <1370041a-6373-4b1b-ad51-f019671add11@suse.com>
Date: Sat, 5 Dec 2026 07:39:58 +1030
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
Subject: Re: [PATCH] btrfs: do not split COW direct writes at old extent
 boundaries
To: ernest.borowski.git@proton.me, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Filipe Manana <fdmanana@suse.com>
References: <20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me>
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
In-Reply-To: <20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/5 06:10, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> btrfs_dio_iomap_begin() ends every mapping at the end of the extent map
> that contains its start offset. A read and a NOCOW write must stay within
> that extent, but a COW write does not use it: it allocates a new extent for
> the whole mapped length. Ending the mapping there makes the new extents
> copy the boundaries of the old ones, so a sequential direct IO rewrite of a
> file that small random direct IO writes have fragmented allocates one new
> small extent per old one. The file never gets large extents again, and
> every write pays for one extent reservation, ordered extent and bio per
> old extent.
> 
>  From 6.15 to 7.2 this only affected nodatasum files, because direct
> writes to files with data checksums fell back to buffered IO after
> commit 968f19c5b1b7 ("btrfs: always fallback to buffered write if the
> inode requires checksum"), and writeback built large extents again.
> Since commit e9b7b9d9e78e ("btrfs: use IOMAP_DIO_BOUNCE flag instead of
> falling back to buffered IO") in 7.3 those writes go direct again and
> keep the fragmentation.
> 
> Let a COW write extend its mapping over the following extent maps, up to
> the first preallocated extent, which the write must fill instead of
> allocating new space, or compressed or inline extent, for which direct
> IO falls back to buffered IO as before. Reads, NOCOW writes and writes
> that could not reserve data space up front (NOWAIT writes, or no space
> left), which can only be done as NOCOW, keep the old limit. The walk is
> capped at 256 extent maps per mapping, so that a mapping cut short by a
> fragmented free space does not make the next one walk the same extent
> maps again without end.
> 
> Measured in a 6 vCPU QEMU guest on a 16 GiB virtio disk (a file on the
> host's NVMe drive), on a fresh btrfs mounted with noatime and
> compress=zstd:1 (direct writes always create uncompressed extents): a
> 4 GiB file gets 20 s of 8 KiB random direct reads and writes (70/30,
> queue depth 16), then 20 s of 1 MiB sequential direct writes (queue
> depth 4). Three runs per kernel, alternated:
> 
>                            before          after
>    rewrite MiB/s           73, 84, 82      856, 1002, 1134
>    MiB dirtied (vmstat)    4060 to 5117    188 to 284
> 
> No buffered writes run in this test, so the dirtied pages are btrfs
> metadata: before the fix, the rewrite dirties more metadata than it
> writes data. Writes to the fresh file run at 786 to 1262 MiB/s before
> and 1094 to 1451 MiB/s after, a difference within the spread between
> runs.
> 
> Fixes: e9b7b9d9e78e ("btrfs: use IOMAP_DIO_BOUNCE flag instead of falling back to buffered IO")

Why you think this is the cause?

I didn't see that commit changed any behavior related to this.


