Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772198;
	b=qkfM63Qp7JqOZSlf+W5+4Pjd6v7+yes9wzqEugDId/mQmI2f6M4wXzebi9lxptQEXPOI
	 GSJgprSv43gL9y2zN7qSa9bTkeUJmDsO5Y7frKy9R6ifenj/Uh7y3aEqEPVnk+QGcloA/
	 XUcP8+fgv23J7zwv+CZQwS9akNuBfZTpK3Y6U0tU1I7lgRX1hoyBHUxxZ9B5Jog7J5oF5
	 klymwGKp6m/eAFK4sOJGCp2RYT2V0aCZO0VTPK39pTq3qAnbHHMEHMaerjrWLPIS57fQq
	 SS+uDvF9f0zbY/Bk+lA3+0dn/l3+GReF/pg0Q7GxlXCRLPmcrF1RpYC+2YdLNrQVO6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:References:Content-Language:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BJmhDwRmNWOvQKLzLsFQBl0dsvPdSbAozJuySWtYvqA=;
	b=sqEngbYo6L5qV95rRNPQ0fRjoKyz/8i/VoG872zNLzj2BS4CKz8hCRPdIx3Uw4VGCexp
	 JJbGAgSAMrgJdgI7lhFl19HvHJkwzuuvVOK76Dn0pGYpaOSCvwjL7AaLkzrda07XPwUun
	 iBeEVhLW0BK7BSanxGOIVMXYxjqbv+HZSBV9yZrQaJ2Nfam+IamOjeOup07nUQ80+S8Yy
	 TBwcFFvoQl0bM1pabifasC49GVYbwtOrXEXBeEJKqvoQb617SkDev0XvsOMQB96w2y28f
	 a4VkYegnecu9peoWFjVSaJDilHG32NeUjSQBbXMU2dxqUkHsjWzf2fnnLQb+I+zgjWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OdGp3prA;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BD1606A688
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 23:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BD1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OdGp3prA
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so2423627a12.1
        for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 15:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796772196; x=1797376996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJmhDwRmNWOvQKLzLsFQBl0dsvPdSbAozJuySWtYvqA=;
        b=OdGp3prAFuWsGFBa8puRjtGN2JqJ/80EQ3CVlUUFYuahS+7/CNjld5nCDruny0eQwV
         /Sv9pJKYk04Bcz9VAgUElhrtOe28GsSnA6PVJSpW2RziPwxFxbBTsK68x6NsH+4fQQ8q
         urh1HoOhH3J3KPQc2HD4bneKv21iFWclsbeINzLQSuQRgRNu3xK5E+HUvNd/zxQhOVMK
         ZjJEz2QeiVsmG8UKNgEDHgEJRqwoXebb2q9x46T1bQ0D/l5z4tFTHE8TiTqUQHXzYR3u
         DiF2egj9hQDDCZFoKtbKtYTsMpi0bFhUc0PKXviqj/Az6lj7XCiiLBPqRjX2IqBjPGmQ
         MsyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772196; x=1797376996;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJmhDwRmNWOvQKLzLsFQBl0dsvPdSbAozJuySWtYvqA=;
        b=X2sUVS1Ve5YZyHegeaa9v2NjCI/qzrJvwAKkaemfRnDOqyf/L0reZ9lfKJSU+sRSo2
         rvSA/uYGzMlabjHDeRLVKgP25brlz8V8XGSrBqMDRGMj34I4KrQnRf7CHryP5H3NYuSm
         2cJV0EPXo3lCfuozS2adlFMnSIxK3j2y474RkAryUOHqAMKGeIUvQVRIhT1EoLV/TT16
         sGSP3S0bbfqLZvNn9NFR0i965BrmmSp0JdVjAFIKPiwX5FNHW4IGsFYgyZbonwMWD7Qs
         /A6D6qbEF9IL6PPZbjZMYFXqcZHai1CQgcfifFYobPNL16JEJw9eD/axWifZrJPIJX8A
         80fg==
X-Gm-Message-State: APuU4Z/DmCIOKpuGm0+VYaNvPGGD5+ZoqwSTaFxkyLt2xefudf9s4nW4
	QTUJ193qdJB8bEohou+lD29x5rxu3nYcdDFPToccc04ZV+ObX69kugtqKyesKKA6tJW22SFjDBj
	//YrNCEnJ7w==
X-Gm-Gg: AZFdTZfoQrTWWL6WRbOc/PwxIYFyvIo6O4C7ZRX0OvOFvDMPQbSXApifxUH4KL20HT/
	V4PD8cbyH4txD58gps7YCrjCsJxW4VLm/RPvTmteOYrvyTXverCUqiBsEFraSugABIjHgwuNrgY
	I/u48eNYthn80nK8+7WegygW6krDXaqBPVd7qq0OygKXOhnTPLrpuXKIcWtDfy4IkQhfJA4iv7l
	/MjIuf5m03NkZPKgFc1+SoX/TtSaKxDdkMHFAMKME9EXfg0P0eMdDuf9LzWI5D9IMNurRPpAz2W
	OHiRfL9GqzzOWF7lIsOZqLInCIy5jgchFjSJU8yg05qNPtJj1wETZUxR552HuxXVzcaWAcQbxgq
	yjsCrJDQ8XeyZbLOVW5IORlDPxgII7grWutNR9tHz16eRmkLFBsHBljoDbyV5Q5ym+xCJaSBZ+G
	djkrbuNU1HKgUOGeYz36VPPP6x9bubQY8rPqPZCISNf62aS0w4pmiubmsxHR92PbJOKg5kwFwCl
	HbwBgoEnyFUicvJ1YVy+vE5u7scgVHwGN5Kmvzv5SzUt9W0cgIE9B440FOlIPD7DFBB2zCudSTK
	4XmrWaJc1ARtubNB0BDs
X-Received: by 2002:a17:906:d54a:b0:c25:5159:6a25 with SMTP id a640c23a62f3a-c5576f7b4acmr320085066b.6.1796772196001;
        Tue, 08 Dec 2026 15:23:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873440280sm258254a91.3.2026.12.08.15.23.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:23:15 -0800 (PST)
Message-ID: <1a79d045-41e1-4e52-9151-f5e793d39d20@suse.com>
Date: Wed, 9 Dec 2026 09:53:10 +1030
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
Subject: Re: [PATCH v2 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796766946.git.wqu@suse.com>
 <f6ee4c839b499a55b74425ab554b775b3386e4fc.1796766946.git.wqu@suse.com>
Content-Language: en-US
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
In-Reply-To: <f6ee4c839b499a55b74425ab554b775b3386e4fc.1796766946.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/9 08:49, Qu Wenruo 写道:
[...]
> @@ -541,6 +547,14 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
>   		goto unlock_err;
>   	}
>   
> +	/* Bounce buffer allocation can block, only needed if we really read from disk. */
> +	if (!write && (flags & IOMAP_NOWAIT) && need_read_bounce(BTRFS_I(inode)) &&
> +	    em->disk_bytenr != EXTENT_MAP_HOLE && !(em->flags & EXTENT_FLAG_PREALLOC)) {
> +		btrfs_free_extent_map(em);
> +		ret = -EAGAIN;
> +		goto unlock_err;
> +	}

Sashiko is being unreasonable recently. It previously rejects the early 
check, mentioning hole/preallocate reads should not be rejected.

Now with the new check it complains about this check is too costly.

What the heck is going on?

For now I'm ignoring this review comment, and I still believe this is 
slightly better than even rejecting hole/prealloc reads.
