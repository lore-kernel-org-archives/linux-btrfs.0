Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317755;
	b=uovcsFrprgZbWWU4Yt+6BrIVu/qEQRvbAsBxKiXZKhFOdhm5o5OlvVkEoo+JywbNSr58
	 XUoy8oG3uiVPNw0hEpi+WOjljy1jNtZQVWCIVn99t3Od0veNgpQ5Z/f6YPMmmSWA0c6GA
	 3kRkSCIBJoOByBkz5dSdOcu4/3lxt4X/PCBE6vlomIJMFBXSw6QE73opCB9krYraf7tC3
	 mcIiibPK3HYlkJ+uQlQMPgY+vCOmEkijle8CvW3gqLWmWG094vd+56TTLiVx9DeADCwKm
	 4pNvj6+maGm0gWpoUwncOebVPoZXJ7349eDn8ZFcctwOwAkLjLZ8voPrK4trdLdG1fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9oj11go6u3djO3L52BrZrL33yFpyVjNji1tlumvY7ak=;
	b=TbYo6Dl4ev+Z0VC4BTGdc1miEKOQima2/KxOUlMGm9NTkJdyaST9I7UPULrfOClJY1dR
	 Vr5TJMMIC26uih4mo5CT/3ekUeE+ibB0C0Qz3OEETeqY3OmwQ7zHpmVwxbquR7kmSkfCd
	 pIrUCOlCFziRYi7DkvCchVMvzlm4x4nLHHDyXLEvb4Hz2UaoLkci5Lx3YAUbwER7yn+V6
	 jqlfhrtpHrqz1dWby5YMm8Ud4HMbj4cwLGOQ7jTHBSgLte0WNvevkuaCs1rIykpQ0bela
	 HTG8kG+W9H3CAZDlwYU0Rv3qCn2T0BJ9q5p+LXOIlXhOusJ6OH4HICFZdLtkHubYi1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RCXsVWG4;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637ED606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 20:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RCXsVWG4
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1898950f8f.0
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 12:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798317753; x=1798922553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9oj11go6u3djO3L52BrZrL33yFpyVjNji1tlumvY7ak=;
        b=RCXsVWG4E+tu1yd/meHmcL7XQivFin9MDD2sjt98gQ8N3FGadzbgEeAa3jT+bZ0Oko
         V2TacF8tkSdraDNed9e5AUe3eVyMqSY9Q+8dotpsM6DZf53TV7eA8EOGFueyXbMZzIYN
         d7XQTEYsaHim9eI/m1YwFlYT7VcuNqXPCtO/O/ZvQ0gjzK438lYJMJ0QhadfgdrmfFjz
         w8tz7Jc2QoYkVHN15m0YM0xu4n0ITZgNVmvpRCjyiKIFqVLBmuKoZyKy0dYZOvRk9z8K
         G2Z9olIOUjoNk/WodGP2Wo/+7/fzVG/4PkdvWMERJdj4FdFHXBDj3Xs0gk1/+LPInK7X
         k3gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317753; x=1798922553;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oj11go6u3djO3L52BrZrL33yFpyVjNji1tlumvY7ak=;
        b=zQJrZukYoDQHLwwJstX1ywWAwnmRdOkJtiGIr8rnb1veguHczeGl3u6nu6q22z2WQO
         sBn2TUdpBGDPSPGefU3mfwGxdpsrgrxnxzzMhNYEUwF/cVF/fJ2W/Tr/hG6C7dfxQzDO
         TeoCkC00Q1NcyoP/2mKCm/QtCxDJqD2ZdAIupi2l/HKK6K2TnnFcN6qSyI4//V/iELMx
         x6sGO5NsjDlyIj6N2pQIf62dTryWlDNaHWAuoiON5M92aK1sIQyWJk2XX6r+ITPG+qa3
         K92cm9O72nmjno1ZGdQrQjlZXqlhcAVV3IjBVuzjqHyXUQ3f2fC3HYK5SByz+dHc2PVe
         7ybQ==
X-Forwarded-Encrypted: i=1; AL+hErGSeJLKqLFUAeT7XBUxPs68FaKqe5MVcdRMSziobpD70XwMwKHWe8xjVtYYNHIyyG69bXXDEJpl5XVB3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9hHfs2r2ZDBIgzU2yRd2JUIn/fl5p/ZIXeruvtvzS4ylNqfvT
	WbzVlimo9jR1ywEulL8ecrh/96L23gVvdrNpcPEqpuQLsCIwcP+DUkzHggxmB01ejiU=
X-Gm-Gg: AZFdTZcZv9LST1tqLnZOXA0SLAaBlcc+BcoXuS+LEo5gwGkA+F75A73pNYEt97YK54c
	SuFlKTI7q5VcRz4xdFRZ7Oxt23pPIPt1/laXmNqlRNv6Rvkh89Ns5i5ibsj8bp3YI1li6hZvXRN
	DfMwcbfqzfzTo7aKKxsxhte51fiv+FWQtflwN+21aJgYOQn/xB+f/WmNTIO/E7zyquY9upqEYNx
	I0dDDArZ2cNAj9Ry78KUd09fsSbARPyp55CmrMu5+ewB98DdKYKYLZpeH7psg3ptTnjboAJt0aO
	0NKUrCj0BWjn3TZ0NfVduTxaGopQw19DviBr8tDamamlOqsuhudVNXg2dbtarWvA4GJcH9hEWrw
	gePBykBYZYppjOeuyGF/Ge7BjMyuUw2XbytgUnKi0xA2fwtNOtRZ6CUvFpjXYvGMC4DbMU1tTFG
	uZ/tew4GtwWTRULrGrobFfROKZJLgD0/+KwJL3n4UbwgoWUDMjjLP8oboGq9be8SvAtROn5TkCR
	DSPHA3HlPhcx5zHfth3vOWw2cI56NYH4QYeHBYeXF1/P1Q7VcVmMADlUTUjfwyK+rNG+60JaFzZ
	AA0xgyvaYz/YTr3q32nz6XU9O/O01uYc5DfUYv9FXoQ=
X-Received: by 2002:a05:600c:e552:b0:4bd:d2be:c881 with SMTP id 5b1f17b1804b1-4bdd2becdc3mr190851525e9.0.1798317752628;
        Sat, 26 Dec 2026 12:42:32 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm51310422eec.15.2026.12.26.12.42.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 12:42:31 -0800 (PST)
Message-ID: <706dba14-cd73-4488-8950-13055f9e90fb@suse.com>
Date: Sun, 27 Dec 2026 07:12:25 +1030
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
Subject: Re: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per
 path lookup
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Daisuke Mizobuchi <mizo@atmark-techno.com>
Cc: u-boot@lists.u-boot-project.org, kabel@kernel.org, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225010157.404767-4-mizo@atmark-techno.com>
 <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com>
 <CAC928HZdR7xCwqp3S8tgttG=DG=5MPHcHZA8W=WFf0C2e5E1AQ@mail.gmail.com>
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
In-Reply-To: <CAC928HZdR7xCwqp3S8tgttG=DG=5MPHcHZA8W=WFf0C2e5E1AQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/26 21:26, Massimo Pegorer 写道:
> Hi,
> 
> Il giorno ven 25 dic 2026 alle ore 02:17 Qu Wenruo ha scritto:
>> 在 2026/12/25 11:31, Daisuke Mizobuchi 写道:
>>> U-Boot can resolve a path that Linux rejects with ELOOP when several
>>> path components are symlinks. btrfs_lookup_path() passes the remaining
>>> limit by value, so each component can use the full allowance again
>>> once the previous recursive lookup returns.
>>>
>>> Share a single counter across all components and recursive calls in
>>> each lookup. Decrement it for every symlink followed. This matches
>>> how Linux applies MAXSYMLINKS and bounds the work spent following
>>> symlinks even when the recursion stays shallow.
>>>
>>> Suggested-by: Qu Wenruo <wqu@suse.com>
>>> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
>>> ---
>>> Changes in v2:
>>> - New patch to count symlinks across all path components.
>>>
>>>    fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
>>>    1 file changed, 22 insertions(+), 13 deletions(-)
>>>
>>> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
>>> index e08c51a534d..345f442dec4 100644
>>> --- a/fs/btrfs/inode.c
>>> +++ b/fs/btrfs/inode.c
>>> @@ -236,14 +236,9 @@ out:
>>>        return ret;
>>>    }
>>>
>>> -/*
>>> - * Resolve a full path @filename. The start point is @ino of @root.
>>> - *
>>> - * The result will be filled into @root_ret, @ino_ret and @type_ret.
>>> - */
>>> -int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>>> -                     struct btrfs_root **root_ret, u64 *ino_ret,
>>> -                     u8 *type_ret, int symlink_limit)
>>> +static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
>>> +                            const char *filename, struct btrfs_root **root_ret,
>>> +                            u64 *ino_ret, u8 *type_ret, int *symlink_limit)
>>>    {
>>>        struct btrfs_fs_info *fs_info = root->fs_info;
>>>        struct btrfs_root *next_root;
>>> @@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>>>                                return PTR_ERR(next_root);
>>>                        root = next_root;
>>>                        ino = btrfs_root_dirid(&root->root_item);
>>> -             } else if (type == BTRFS_FT_SYMLINK && symlink_limit >= 0) {
>>> +             } else if (type == BTRFS_FT_SYMLINK && *symlink_limit >= 0) {
>>>                        /* Child inode is a symlink */
>>>
>>>                        char *target;
>>>
>>> -                     if (symlink_limit == 0) {
>>> +                     if (*symlink_limit == 0) {
>>>                                error("%s: Too much symlinks!", __func__);
>>>                                return -EMLINK;
>>>                        }
>>> @@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>>>                        }
>>>                        target[ret] = '\0';
>>>
>>> -                     ret = btrfs_lookup_path(root, ino, target, &next_root,
>>> -                                             &next_ino, &next_type,
>>> -                                             symlink_limit - 1);
>>> +                     (*symlink_limit)--;
>>> +                     ret = __btrfs_lookup_path(root, ino, target, &next_root,
>>> +                                               &next_ino, &next_type,
>>> +                                               symlink_limit);
>>>                        free(target);
>>>                        if (ret < 0)
>>>                                return ret;
>>> @@ -349,6 +345,19 @@ next:
>>>        return ret;
>>>    }
>>>
>>> +/*
>>> + * Resolve a full path @filename. The start point is @ino of @root.
>>> + *
>>> + * The result will be filled into @root_ret, @ino_ret and @type_ret.
>>> + */
>>> +int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>>> +                   struct btrfs_root **root_ret, u64 *ino_ret,
>>> +                   u8 *type_ret, int symlink_limit)
>>
>> I think you don't need such wrapper, as there are only 5 callers, and
>> only 4 of them are real initiators.
> 
> The effective initiator is the first non-recursive call to btrfs_lookup_path(),
> and considering that all non-recursive calls to btrfs_lookup_path() use the same
> constant values for the second (ino) and seventh (symlink_limit) arguments, I
> would drop them from the btrfs_lookup_path() prototype and move them to the
> wrapper, thereby keeping it instead. Something like:
> 
> int btrfs_lookup_path(struct btrfs_root *root, const char *filename,
>          struct btrfs_root **root_ret, u64 *ino_ret, u8 *type_ret)
> {
>          int symlink_limit = 40;
>          return __btrfs_lookup_path(root, BTRFS_FIRST_FREE_OBJECTID,
>                  filename, root_ret, ino_ret, type_ret, &symlink_limit);
> }
> 
> This makes the interface tighter but tailored to current use cases. If new ones
> arise, it can be expanded as needed later on. What do you think?

There is already v2 moving the symlink_limit declared in the callers.

And v2 is already reviewed.

Thanks,
Qu
> 
> Regards,
> Massimo
> 
>>
>> You can modify those callers to use a local @symlink_limit, and pass the
>> address into the newer btrfs_lookup_path().
>>
>> Otherwise looks good to me.
>>
>> Thanks,
>> Qu
>>
>>> +{
>>> +     return __btrfs_lookup_path(root, ino, filename, root_ret, ino_ret,
>>> +                                type_ret, &symlink_limit);
>>> +}
>>> +
>>>    /*
>>>     * Read out inline extent.
>>>     *
>>

