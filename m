Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182312;
	b=qf/tqaQip8ZVAf8zijwZRcUBF5TT5q7ZV5rKJnA4CIRJg8u+EV4tm3X4fQIAEaD/gSp8
	 XDaK2I9j3w3KkzttEhJ6gD4Z05R/AtFA7GNieeb9YjOEk/am8zkkkJq07n5XZJu9JM5xX
	 +nIfs3jHneEM0Z96b0C1cvJvxO4v2Rmovgs7ahKGBi0UmqfoUASLGaHq/W+Txt2tZGJ6o
	 IOgc0szmLr3ab0kEpMAJIxiwinbMtW+WTeeWAgsgNqeuj5WiCg2JQVGbOpzPhlEDq5opf
	 A3PR+vE83whhxmmo9htijhzkIRr1TkLBFohJF3IzPChHg6/3bHyiZDwGibosZOM70Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MDJQt8z4TlSUSZYUTA82Lth3OEZyUfzTKryjSZQph2Y=;
	b=Ua7RihSJP3XlwRbABgSeKaQbJLnq7PUIH0v/fVSsOU57ctpacd1cX6JXigAADtrvsX3h
	 Q9dAQmj7qnUccCqaKbqa3H6If/hEu+dSb4GKr4RzEhM60oh9K0b7ofqKZmcIW2GDS5TJI
	 EOfih9+oedLoDquQj25UDc0Bfj9YEwznr0wsE13eE9C0hqS+XnlJEMqPxiuB8TeZ8zdDf
	 HGDahc7uiWCsSqf/PQz6WYUvLRxGDDEcQWr3kYfhQ0SIm+Uoc0YWV2Y9qXYpTffW27cKw
	 vXBgs+/ZC0NSFpqoIbuVTIyof7JypePW4KkMEshQ9fa/TyS4Z7v9/6HF/sEMhb2zbwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Cv9sf0ZE;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C27606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 03:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C27606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Cv9sf0ZE
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50933bdf4bso2347234166b.1
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 19:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796182310; x=1796787110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDJQt8z4TlSUSZYUTA82Lth3OEZyUfzTKryjSZQph2Y=;
        b=Cv9sf0ZEQgvjehb02whxxD+koAj+oZeQ0d9Rjt84Zo8JkoVb/9k86/9f7+eKmVgKWa
         HnprSejhxdQDeZk92KKzZBtFbofNE+AXsxRY8kRz1gYqjqlPgGBXBbVv2B/qdSyvlnga
         5D147w2wrH7y9rApmzvf4hvAQjsAg1SVlzK2yxBjaJo/Skub8TjRM5LkbV2LcPWl0Wj5
         BmHtywCtfr5L+SjVvnZ/0xqGQy4v32OtnAqzXWJy7s6PCdQscAfHvTckaoU7dqnjtdZv
         RhSMp8hsJpwef008+KG62OzlXNaGPP2+8uFGZob8/c3sTWSwjrfcbSRChZuCisl4nK/c
         GUMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182310; x=1796787110;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDJQt8z4TlSUSZYUTA82Lth3OEZyUfzTKryjSZQph2Y=;
        b=2wMQxE4H94wi2Zj78ROa+JIclW7PJHlHhfQg9DmUy8b81vErEkrYbxghriZ5OMDWqx
         4Owb/cSpHimstBS0yftvHBopxiAiM9fsHNFPcpU2wQzvEHuOuZK8qyT2OVsMh1b1z7EN
         z9/psI+Ka4IS3eCZJsIIVHtolBcJpq5IDOTWdiCCuZBLJ6EkFHOcBolZv9RQCh9WF9dg
         ZV4CTOJCeBUI7qUgiMv/h88L21ZhyA3kd3BbATVxJ4iFYDEbNodRszQ8TqCP/EngO8sH
         WiaO3EfF7W9e4Lt5No+DTSoG7ww9+LRqhWngp1fAeErhQPT8MoTG3x/XScQnLGYrQRFn
         mgeA==
X-Forwarded-Encrypted: i=1; AL+hErFlIN33eQ/a+vKPUYPd4HEDc8QV26rQo7kxU79iQi9Por+NSH07SAqu8onwNs5Dz8Vpbx3Yl7T9lETKLA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VSBkLbEhh16gXmgfuDWUVlAy+PSJ6OENwCVfoc+CPQpwjKLsI
	g444JJgixaBQhQR/q2fcuzTFKszzqkkEKXdSVbCZ2WzufJJQ/zDmOkJfZ/l8r/nlvNw=
X-Gm-Gg: AZFdTZeV3AFZYascEfoiIUyGI0KUaCpqUDF8xsDMkATDeYFa+IA5xTtlqAyV9UKUc1s
	S+xIB4/wIedDNvak6E4Fdx0wDmtagfo5psRkRmhFNEPS++5P4+Qfw54ws8BOtO63YUqxiu2f56t
	fP+uW0SDSTQKpzavFhYjrsPWFh/jxCXsKcyIITtlomFIMy9DWdJn3c+PLe49wfjhexF2ObJ6ITd
	0od12WBrGkFq04ddIWzryVABNs/S7zpRTuPjG0QKqHNsnnF0RyI81G0J9Iz7jw2N/4ylbJu/Mdx
	gmWF/eGQZ3jY5eWgpyxrDAII9gIUkoXhYL8YAvb621jub+oM20QdkoYd8+TekE47KIFSMfjGTVU
	kFs97dTLYPMfYxWwpKW1dNORYZlrrD5N9KL8QvpMJBaEdeARTphPi3H6KPDKbT5t13Tvnq4oP/L
	wcHc6K2Eb/MQu1l/lTuzlaJjo0+jpJWrsuCP4ECTej1eBhki+2fQ5+yfDwCVYjoLbCyCiDivj0W
	FHAG41tO511GEKBUOdZnYTIpI61FUfA7gSxndcZhSKbVdIVwMik00nG6MMu4pGGJEc7KoCdqA0l
	07RKuJcwsOi4NI8mblW+
X-Received: by 2002:a17:907:3d4e:b0:c4c:e91f:e1db with SMTP id a640c23a62f3a-c51319a7850mr3389765166b.25.1796182310582;
        Tue, 01 Dec 2026 19:31:50 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a8asm191077085ad.24.2026.12.01.19.31.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:31:49 -0800 (PST)
Message-ID: <0694a7cc-cf2e-41f1-bd5e-4dbbda284178@suse.com>
Date: Wed, 2 Dec 2026 14:01:44 +1030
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
Subject: Re: [PATCH] btrfs: don't drop noacl on a remount without acl or noacl
To: Yifan Feng <evanfengff@gmail.com>, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 Christian Brauner <brauner@kernel.org>, linux-btrfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261202002243.72027-1-evanfengff@gmail.com>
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
In-Reply-To: <20261202002243.72027-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/2 10:52, Yifan Feng 写道:
> btrfs_init_fs_context() sets SB_POSIXACL in every new context, and
> btrfs_reconfigure() applies the flag when it differs from the mounted
> one.  So a remount that names neither acl nor noacl switches a noacl
> mount back to ACLs, and the ACLs stored on the files are enforced
> again:
> 
>    # mount -o noacl /dev/vda /mnt
>    # findmnt -no OPTIONS /mnt
>    rw,relatime,discard=async,noacl,space_cache=v2,subvolid=5,subvol=/
>    # mount -o remount,noatime /dev/vda /mnt
>    # findmnt -no OPTIONS /mnt
>    rw,noatime,discard=async,space_cache=v2,subvolid=5,subvol=/
> 
> mount(8) hides this when it is given the mount point only, because it
> then passes the current options again.  Before the conversion to the
> mount API the flag changed only when one of the two options was given.
> 
> For a remount, set the flag only if the mounted filesystem has it.
> 
> Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Will push to for-next soon.

> ---
> Tested in QEMU with mount(2), mount(8) from util-linux 2.38.1 and fspick()/fsconfig(). fstests -g quick plus 71 acl and remount tests give the same results with and without the patch (BTRFS_DEBUG, btrfs-progs 6.2).
> Found and written with the help of an AI coding assistant.
> 
>   fs/btrfs/super.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
> index b424cc836bd4..2770ad797a21 100644
> --- a/fs/btrfs/super.c
> +++ b/fs/btrfs/super.c
> @@ -2204,7 +2204,10 @@ static int btrfs_init_fs_context(struct fs_context *fc)
>   	}
>   
>   #ifdef CONFIG_BTRFS_FS_POSIX_ACL
> -	fc->sb_flags |= SB_POSIXACL;
> +	/* A remount without acl or noacl keeps what is in use. */
> +	if (fc->purpose != FS_CONTEXT_FOR_RECONFIGURE ||
> +	    (fc->root->d_sb->s_flags & SB_POSIXACL))
> +		fc->sb_flags |= SB_POSIXACL;
>   #endif
>   	fc->sb_flags |= SB_I_VERSION;
>   
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

