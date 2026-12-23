Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014566;
	b=IAwz5H5ESqrqrhIadGi/sneqE7Ho+GRZfKvRVto3g/2fHy6M9n6stOPqpfLsy/mIJmv3
	 SkUVMU6nEKWM2fD6UPgJtBPMrdQv/SBxZ2tyzjWEHbsQ0HvukRzw5vdgmhIv5B8PUyplz
	 eJbIuBgwwScv71jLO0GlT5iHxDx161T7xYwfNaNrwF73dKeoPJhitBqk52+o3wyE+LL09
	 llHQ1xhOxVk3T5HN10SYyZf2qDD+z6cmIXpC79W0YGoEbCgxpz82pV3q85xmVPJ6JiZrp
	 tr8VPKDtuLsYWiHPXT40R89RSPBE+hJHXvdsZJUTk8DCxLqCmH7M70r731dYvbD+EQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cQtu/o87vl3TX37Uu/mgE4R0bEiXPrq/nJb6aH4XpBE=;
	b=eaptKunUuIBv+EqSci+R0kdSYDEP6gJxG3j51kkcyx6nnPevyg3G6nD/GcizUo8yCAf3
	 zac21AiE1HdZ4CeF2CHCj36RNh5x8A3OfGEljqAH4mCq7EPXQuqAr9sNoQVcQGKOKT+Vb
	 Q2OGoyyG6C22QFJPuR7TJn49BiDF5yj8KQzvAKA5T1R6L9kUEBMvT8VURTBdV2/R1Py5f
	 o9I/ZdmHA9yn7xN7d3cr67uq/6J3mpQ/DAbO6NowUBKfq6bdqWKJzweSEDwAZZzz2n5Lr
	 pdCvaucKRC+HkDa8K1RqzxsgsycAcPi9p936kcG2HTwW102qQwfLLZIeFqViHkoo9OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZquduyC;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CB8606A684
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 08:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CB8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZquduyC
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1980286a12.2
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 00:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014564; x=1798619364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cQtu/o87vl3TX37Uu/mgE4R0bEiXPrq/nJb6aH4XpBE=;
        b=GZquduyC2IHSB/EhqtFjpSCFshVJtZGsfTtYYWSHr+lhaqhDI3M1DU/6exmOAM/4lR
         6bePBRxKkRHV2nSkHFWD4AzjSUi1IXHbYtaGL8XT0Zra4BH97nZLuhR5HFVV8Qm2IxCV
         mRkMSYIneqJXkefbu1ZuLa+QexooXLbfAezHHMBD5Gsw1PAPMs3IdoMc/db+GTPzXaxO
         2rdib8Spna218G/mlAAVUMkkbPhKVNE9XfSyEJOYXPKBCvyoQBjcxO48ZAVol+Axoljw
         HTTrtZ++E2748DXO4D+vJmfRrMUC8cXIt0Wgn+dyqlh2iw/fkWdbdfY9/k00XV6pKmzw
         kwsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014564; x=1798619364;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cQtu/o87vl3TX37Uu/mgE4R0bEiXPrq/nJb6aH4XpBE=;
        b=U0icz7FxdXXZisGSfud1nuzbu39JyrGSbGTFK2EYeLAuwKP8tDYEI0ow9Q915Fni9p
         wAv8p13dUo7+0o+rvmY8qFTN6C9lRmFwT2WXToMKsrHY9I1juLKxDzb0KKIwkxmzEHEx
         6bciBM73QP4cU6guiKRI+g8cTdo9yCFSAVEZboM4N6C5mGyMP47EvmOBE4NAous8Tt5v
         1vVNB0lH5NMGWXxAxGon29vwwp3cKPMfGe7fld1YQc0vciZp42cpkI3O2tAITFNHVAs0
         LpoR/h7pVBdiPGHm+MCwcnIHCkM13G6C81o0h5iFcQXehrkRmaC8+MnnVGNc3YLsSYTo
         RNxQ==
X-Gm-Message-State: AB4q+uGRpP0faNhtXeXZu9zbXD8H6NzGvgBNpaR+uRJQPGePy+THd7rS
	AsilW720JrG3xgR0SvnvjVcxJdeGrb8ok4bY6yJhyyn/U2ukSQLEml68
X-Gm-Gg: AZFdTZe9ByxBlob5Gxz0AmE3TBw9T5R0pO8lEB/2MNVm3C7yf0ce4ImZIdS5gRx0cXj
	LhcBmLHTKEnWxIG189yW2jzP4eoN84wO92lA3mM6gjSub/uqnx8VBtYFiJgBLL4wRh7FPPZaSAC
	uyLcds8Voow76VnUvyo8jPfeWjXo77xT0mVCsAzv/j/HgFRYvGV6WNHBOdyjeT5X9icc+Wh7S2h
	Us4kcDx3I1O8vCF+mG39PvQ3GAIFPPvnJqrqKtNQ698C4QlLYTcr+FsTDq423Pn2xbchsjZUqij
	RRWK56YpOjw6n9NjlIgh8Vjyk2SIpBsc4anRUWM6svRkz57/1uCXaxrMA1iDDhwYXUZYqKEuYv3
	6jb+LSAs+alGUIH+dYYjh2nFjKDR6cCLtAvzudI6klO6Fhs3N+JqXh2U/Q7QfCCNcT4BnvLjF83
	1aO6mJhXRNw5r3/NIJxNH+m4CdmxvVjpy+7om7WS3uJNbhXAdhIOhrO+ILo2NZYRFLtdsJCLsHX
	z5cklOdvaKjHXTKoAgVcBETgAdI3pxVjaHGy2LkV04xTlnSgcYRl41s77vjgM3P2AQBc85cajwS
	TA6MdS7DYRWxKpwy4N+gzCCYDqbIq59BSQB/H3dRNO9zRZIH44BDdm7xL6lg/AWROsz4hSFxt1C
	FjefH+WHJoi55
X-Received: by 2002:a17:907:2d2a:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c59ea7f87edmr329387966b.12.1798014564279;
        Wed, 23 Dec 2026 00:29:24 -0800 (PST)
Received: from [10.6.0.3] (17.51-174-230.customer.lyse.net. [51.174.230.17])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm312921966b.86.2026.12.23.00.29.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 00:29:23 -0800 (PST)
From: torstein <torsteine@gmail.com>
X-Google-Original-From: torstein <torsteine-linux@gmail.com>
Message-ID: <36a8fb87-d064-4ba0-be6d-2b4ced1b137b@gmail.com>
Date: Wed, 23 Dec 2026 09:29:21 +0100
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
Subject: Re: [PATCH] btrfs: scrub: copy free sectors of raid56 data stripes on
 dev-replace
To: Qu Wenruo <quwenruo.btrfs@gmx.com>, Qu Wenruo <wqu@suse.com>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Christoph Berliner <caberliner@gmail.com>
References: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
 <61e37b3d-6ced-4f7f-abcb-47d61320d71f@suse.com>
 <49fc961c-faa0-4b84-b4a0-33119ef9a00b@gmail.com>
 <82ede8ee-dc3b-4546-ae13-36a4574c56db@gmx.com>
Content-Language: en-US
In-Reply-To: <82ede8ee-dc3b-4546-ae13-36a4574c56db@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


Den 23.12.2026 09:13, skrev Qu Wenruo:
>
>
> 在 2026/12/23 18:15, torstein 写道:
>>
>> Den 22.12.2026 21:41, skrev Qu Wenruo:
>>>
>>>
>>> 在 2026/12/22 06:30, Torstein Eide 写道:
>>>> Dev-replace copies only the sectors of a RAID56 data stripe that are
>>>> covered by an extent. A data stripe without any extent is not copied
>>>> at all. But P/Q on the other devices cover every sector of the full
>>>> stripe, the free ones too.
>>>>
>>>> After the replace, the free sectors on the target do not hold what the
>>>> source held, and P/Q no longer match the data. When another device is
>>>> lost later, its rebuild uses the stale sectors of the target, and live
>>>> data in the same rows is rebuilt wrong.
>>>>
>>>> For a dev-replace of a RAID56 chunk, copy the whole data stripe when
>>>> any data stripe of its full stripe has an extent. A sector without an
>>>> extent is written when it read without an IO error. A full stripe
>>>> without any extent is still skipped, as its P/Q protect no data.
>>>>
>>>> The cost is the read and write of the free sectors of full stripes
>>>> that hold data. On a raid5 test that fills three devices, deletes 
>>>> three
>>>> of every four files and replaces devid 1, 8 of 213 full stripes with
>>>> extents had a wrong P before this change, and none after it. The 
>>>> writes
>>>> to the target grew from 12 MiB to 13 MiB.
>>>>
>>>> Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
>>>> Reported-by: Christoph Berliner <caberliner@gmail.com>
>>>> Closes: https://lore.kernel.org/r/20261220181209.1017054-1- 
>>>> caberliner@gmail.com/
>>>> Assisted-by: Claude:claude-opus-5-5
>>>> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
>>>
>>> You should check Sashiko before sending future fixes.
>
> I'm asking this because I see your new patches before addressing the 
> previous Sashiko review.
>
> So I guess you are not aware of the Sashiko review in the first place.
>
> Unlike other subsystems, we have not yet enabled email based review 
> reply.

I was aware of Sashiko review existed, unsure what triggered it, and 
unaware that it
was something i need to manual check outside of the mailing list.

>
>>>
>>> In fact, your patch has several critical bugs, that can lead to data 
>>> corruption:
>>> https://sashiko.dev/#/patchset/20261221-btrfs-raid56-replace-parity- 
>>> v1-1-9563bb1bf000@gmail.com
>>>
>> My fault. I assumed the public Sashiko review was the wanted 
>> workflow, similar to review bots on GitHub. I have now set up Sashiko 
>> locally and will run it before I send a patch. I will do a V2
>
> Local Sashiko is not that simple to setup and it consumes tokens like 
> crazy.
>
> You're fine to just fix and resend. A lot of developers are doing that 
> too.
>
> But if after more and more revisions the fix just goes back-and-forth, 
> sometimes I'd suggest to re-consider the approach.
>
>
> The real important point is, don't send-and-forget, human reviewers 
> are not always going to reply unless it can pass Sashiko first.
>
> And Sashiko is not always correct either, in that case you may also 
> want to reply to defend the patch against sashiko. 

Thank you. I will check the public Sashiko review going forwarded after
each patch I send, and fix or answer the findings before I send more.

