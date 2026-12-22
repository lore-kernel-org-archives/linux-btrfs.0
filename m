Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973553;
	b=RJC6kamVnmpvhjUu66FEDpicOB82bEdPylXcVhT8CcG9JHXA45C4rif3QIdKENWZ/8j8
	 +x8MS1PRIlKq2hoVnvrS/ZWamHfp68+YZ0bJOqYyf3+agy3dLRZMteyP6bQlrRleEenhR
	 BFJ/kNxGC1CJ5CQ0j4jjP5tcsV5KcvQvaWmg338g1Sh7KVmNCW0ON1TGrOuOfT1V+uRS3
	 115Wud5m1K+d0aaPlsktGBMAF/SEF+656d6HEFIKealwfBVH/+f2nGMnuEigDu/lejjjg
	 fK8FWCLdF1hXf4GiYELHvG+QO5fLJWLXqFEWl4ZS2AWXd3UnTvSMy8BvlGT3IrZ9yUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=76NV52KL/m108gYJx36r+M1D+mZGywdiIt0b0GyUkFo=;
	b=dX7X7H0oXw6eoTVWk7x8N3Qmff8rg/tLngo/qpBqQu194EJMVSNSSVCCSIaIhUbgxFR2
	 dI0MLWwGy99o4yGJJwUqT4oB3sAq1sK89CFZD4W/gxhdYAO/ww3O7ltQaGK3YXVrVgGAU
	 OIikIx2WdyecSR+bNNjPEIP7HTZQrs2A+3t7VGCPjunVv439BWaIzb3vuLnkF8NPZLxEe
	 Eky6kHLDrJkZRaqEqwYQF3ohVV0LCsbvQDoRT7DajmyXOXin4kXIukTCu8Z8IHsmc0QOZ
	 y7WN6Yy2F5Yb8f/rehuJYDah0e+LlDUnbcgxjbNvHe4N6b5Aks3gVtjW8/yxil/sVzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJewTGCr;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4778F606A337
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 21:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4778F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJewTGCr
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso689054f8f.3
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 13:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973552; x=1798578352; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=76NV52KL/m108gYJx36r+M1D+mZGywdiIt0b0GyUkFo=;
        b=iJewTGCrGvyH8fdi1mfaGLsr3Yb/xwsqOYx4m6EBnfGDUvuXlMDISzoX0W9/r2tw4B
         Vkrh8jHBJFuQbOw1w210Ruqzz+QidVQlW9uAMR036Y4nvhsXtYl7bcXnfpTkbhawUoHZ
         sO8jss8d+wtibqjTwHTUWtnGSZp8P+4DrEZMdVbxOyL3ZloG7sZBkgD7MzeOJ19Vz2Si
         WCMhLp1pfImSwRj/m+0Gw9Wxjoj4eFdrCUpVohyouCdELj0vK55LI/Huavth9NMzRVkR
         b3fGmXxps7s2qT51Agyy2dtY7gIfhQ5YOH5ET7dveBrzV5vzgaCi5SjbxTxqGQ8xtMRy
         YPqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973552; x=1798578352;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=76NV52KL/m108gYJx36r+M1D+mZGywdiIt0b0GyUkFo=;
        b=xCrqwMZO/HBbV9Y8S5yOG+YK6/IPbwV8QvDz0jqadEYLlmuWkcD7IW/kJgeoNz3t8l
         5op6kl+cYgV6IV0xDuX0yQmuMBM/ZgkOwU0NieiTCt4epOeD5QR89NfnlwZBHFv2S1Ob
         UrN7uSfws5PFIZzZzGc0JCKMH5c0eMS3G3XVDQ+ou+NHwsv/JQX4MWiBIGbg/x8mv4xo
         K+lXMHrWYfB6J1TYkEcgksqHkPil4LwmkdJHiMphsmTAu9+jmNCKNAGrPKjZxfDA1RTh
         hxiBpy74Ktmhz3yRVr5DIO14AZ0/s6KUjiqMJWwlDz+8n6KWa+nzkezLWsHNXaAtColE
         WXlQ==
X-Forwarded-Encrypted: i=1; AL+hErEJIGoO7q8e9btqPlTCQ4mt9ClDBYjMpkcX3KOrsLtEonadzjlFHJealbSQXhFH/ps+7KmjGTNh2XWhsQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEn1mXj184B1J8UOK9HXLfVMiV+x3zD05NlxyysIabnfGdtB7Aw
	QiHx/SgjmrA7nU84LCpmVXAHjTbDMjAD+m3lmYV9nLchFMvcOkFEOk0z
X-Gm-Gg: AZFdTZdjZlQ7v9jCbQuYKj3gtUDpNynxBjiX8ax+2sq2nT/DbgQBwxKMKgmv25oQHyZ
	wpLIqsBH7/ubswb7jQMnE0ESwx/qZg1BVjwuBEkCldsQwV/zmbOBWyrkXoGWloxBUX9z3n5q5Z6
	W2c3GpaDGcYGd64Xkm2a09jG4rrddYC2EmejLIfcy3+gY+WhaiDj0R0+wZZeuYrvPOukzp87MWA
	5oAt2aa2r7w7gnnMOY4FUeUq8AwQnKOVnq/Giu1Ko8TMqtnxapcCseEYNVnVSqFe0V/EFGU8x4q
	SrRQifUJSAEs/pm0lLnseoW54dy8w761sw+TWLtmkS9SGg3+nqzNti8wFkstfv1DR0v3Gkhnl+n
	e5/CZwPn4otS4J6GYe4pkF5vG1Ar4Z3P3CkMcapfnJLi7hMIwuruT7GtQM20n5sieQdRK1Qfioc
	7qM+dZJuaLwPFDNA5J/cobxSTugnqvcYu2Q8DJM6FTLRo7ftIeyTYWZqf3nCLkuDe4LK4HOT8rO
	lc6MWAZSMCumeHNN2q4GtZxyrBeeKikeDlWfxYcTfTXiRnNf4lenUx26/7ZMvz8vYa0zTI3NEle
	mWn+a2fRhL1lVpKe7kKcJo+eEd5xtdz2FQf4/E5FCx8Mv2Q=
X-Received: by 2002:a5d:5d0b:0:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4effe8b8e27mr6092536f8f.41.1797973551431;
        Tue, 22 Dec 2026 13:05:51 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm6960980f8f.13.2026.12.22.13.05.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:05:50 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=b28e762add040ad9c0da47025c8209c3db3b8089e15a09a63989df546b01;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 22 Dec 2026 22:05:48 +0100
Message-Id: <DNRKFH77LWAF.19HJKVD6UFTKJ@gmail.com>
Cc: "koraynilay" <koray.fra@gmail.com>, "David Sterba" <dsterba@suse.com>,
 <linux-btrfs@vger.kernel.org>
Subject: Re: [RFC] btrfs: forcing compression per inode via the compression
 property?
From: "koraynilay" <koray.fra@gmail.com>
To: "Sterling Windmill" <sterling@ampx.net>, "Zygo Blaxell"
 <zblaxell@furryterror.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <557fae4a-3c08-43cc-924c-89d1f0f3896d@app.fastmail.com>
 <DMQQG1D324U7.2945KG0ANDDJZ@gmail.com>
 <5225511a-c66f-40e5-b9d6-31ff572496da@app.fastmail.com>
 <DMQYN0GE281B.1PW8AIHGLUNDF@gmail.com>
 <bebe248b-8eb5-48f3-8dc7-ddaf8e4a09c4@app.fastmail.com>
 <DMRFBAXJM4OA.CV6LZNBPYR7J@gmail.com> <avVZZ-u8kmaDyaSb@hungrycats.org>
 <c3fb4062-be7a-4fe5-96e3-fa6c6acc7d00@app.fastmail.com>
In-Reply-To: <c3fb4062-be7a-4fe5-96e3-fa6c6acc7d00@app.fastmail.com>

--b28e762add040ad9c0da47025c8209c3db3b8089e15a09a63989df546b01
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 20, 2026 at 9:39 PM CET, Sterling Windmill wrote:
> On Thu, Nov 12, 2026, Zygo Blaxell wrote:
>> There is a symmetric gap to be filled here:  currently, there is no way
>> for individual files to opt out of a compress-force mount.
>
> Sorry for the slow reply.
>
> This would cover my case from the other side: keep compress-force on
> the filesystem for the backups, and opt the video files out so they
> get large uncompressed extents. Whatever form this takes, I'd like
> both directions to be possible.
>
>> That said, I think compatibility is more important.
> [...]
>> Those constraints together prefer "zstd:3:force" and "zstd:3:noforce"
>> over "force:zstd:3" and "noforce:zstd:3".
>
> I agree, and that was my lean too. An old kernel that drops the force
> still has a working compression setting, which seems like the right
> way to fail.
>
>> If the all-in-one-attribute-string path is taken, now is the time to
>> lock down whether these strings have a fixed order, or if it's a set of
>> strings that can be present or absent.
>
> My preference would be a fixed order:
>
>   algo[:level][:force|:noforce]
>
> with the level optional, so "zstd:force" is valid but "force:zstd"
> and "3:zstd" are not, and with unknown fields rejected by kernels
> that understand the format. That keeps old kernels reading the
> algorithm correctly and leaves room to add fields after force later.
>
>> "none" rears its head here:  it uses an exact match, so "none:extension"
>> is not currently accepted by kernels, and "none:noforce" would mean
>> "use mount option compression" on an old kernel.  So that's a point in
>> favor of a separate attribute.
>
> That does look like the weak spot of the single string. From reading
> props.c, a separate attribute has two costs worth weighing: every
> file that uses it carries a second xattr item, which adds up on a
> backup subvolume with a very large number of files, and
> btrfs_inode_inherit_props() has only ever handled one property, so
> its reservation path for a second one has never been exercised in
> practice.
>
>> The better option is to document that "force" combined with "none"
>> just means the same thing as "noforce" combined with "none", so all
>> combinations are valid.
>
> Agreed, whichever form wins.
>
>> It might be nice to refactor all of those, so one parser gives you
>> a struct with compress type, level, and force, or gives a complete
>> string with all of those written out.
>
> That makes sense to me. koraynilay, that would touch your series too,
> so it's probably your call, and David's, whether it goes into a v7 or
> a follow-up.

Hi, can you try implementing the plumbing on top of [1]? Then add the
parsing/output in prop_compression_parse() and btrfs_compress_prop2str()
as the last commit so that it can be easily changed later (choose
whichever form you prefer, be it algo:level:force, another property or
something else, this would just be a PoC and the main part is not how we
save it).

Thanks,
koraynilay

[1]: https://github.com/koraynilay/linux/commits/btrfs-per-inode-compressio=
n

> On writing the patch: I'd rather wait until the format is settled,
> since the parsing and the round trip through extract() and
> btrfs_fileattr_set() are most of it. David, a preference between a
> single string and a separate attribute would help before anyone
> writes code.
>
> Thanks,
> Sterling

--b28e762add040ad9c0da47025c8209c3db3b8089e15a09a63989df546b01
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCayrmLAAKCRDmj22qf5IG
XMvRAP9YAWrp4c4z3ame3b7br3CgpG6Cj7uHCMFTD0zzfflr6gEAhUwSpbQ//qen
/iiaEtUQ+d6hGI4Shxmcky6W2evqyg4=
=1M2n
-----END PGP SIGNATURE-----

--b28e762add040ad9c0da47025c8209c3db3b8089e15a09a63989df546b01--
