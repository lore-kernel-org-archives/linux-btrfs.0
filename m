Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513868;
	b=qm6a8lGchOzKINq3NyLMTY67G101tcRzUv09OqGokqAZh44F7Fhgz3RNz+J1h+2zvhhw
	 csm9Zk0s3T4aJRFizLF7KYQSINO5FZfZn0FUo5WxyXAt427Nfvoy+wJn0PbO2T1/1/AjN
	 m88XA5Wb+Sc625Z44BP+2uSwZER0DmjIJHRbstM3dEh3gxuMyjCcH258heth/WsJxDpcS
	 p4VuaFo8xV3ueqiV+PO05aYhORUGNdT66G2gPqqAhfrvzQs1mXwcIZsd9r5c0HKz7OIIg
	 rzLFpygQU3nVqzEG+31yT+W0aAO8PjvBbLQTtgf4UQZm/0tgwoxNa0qJPfsFMSzAEhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f4EOcilp4Y5ZIOIGNydMPx1ilbXWmcKvpzS0rL8m3o8=;
	b=EQTa0X36MAcooEme8gSrBH8c5q/hEeD6njMKRuf42SFnWlCpm2qmiA6iwJTJxlKTuixz
	 oVnywSHEaJXewNPcyeXO5DAlTiLlwBnm73CJurQIkbC2UneSVGKIuzQNQNFpoXkV+1eK1
	 RCLrEJwKPIujOrs+6w3A0MSaTyOmjf5Ad+mYFEmyMqifAQxISKBkyQYY57x2sTlvfXoaD
	 Uxi7PnuoyYZpelT0UfvlJHov0zeRZ+//lkGi2AHsfupP9AhQlw2hJgyiNwWRQoMtiX862
	 W2n+LOJ9+zi75R3kC4dNC/DN2R/lTKu//xsXaJrV0Oe/TKA0pKXP13o7GJ2shOKikSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J7tgyN+R;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4189606A31F
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 23:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4189606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J7tgyN+R
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2735650a12.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 15:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796513866; x=1797118666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f4EOcilp4Y5ZIOIGNydMPx1ilbXWmcKvpzS0rL8m3o8=;
        b=J7tgyN+RA57mAezFoCLfoTOLCSa53jC/GaF2XTjCGzrojlNjsRKn8zjmDyS9MwhVfE
         Vh3IePi/4g+7n0xZ8i4i8f/cnEbZ3lt95FcCcfgKAE+hPT/oAMsLYvcwZ9GD2LO/JK5V
         ccsI/kmFMvH4o9Yy5t1KHLtwljZaJfsb9fnLPjQ3aG7RnZfP4/8DLkdl9HaGEeAelCBG
         j4VaXfbZ6XVcPLlFg1bzz9UUXFwTldC2NgpHEVQ8srPSBxxUXsiSyABydxIUd7RVjyD/
         ZY4fiF3aobcfPcQCY7wHvwcfJySizjyVMgzqMe0RT3BUtmbTK4rWuCYAwCiL+EShoh8d
         A2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513866; x=1797118666;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4EOcilp4Y5ZIOIGNydMPx1ilbXWmcKvpzS0rL8m3o8=;
        b=j35Jb67HIl5ipaNXsRtI3H0v6MPsE5k7WfUkzoWpNihU+W6ntsD189s9BISvCZqpe6
         pAUlsrMujCgPqhQwGf0TztAkzvgzSjlQEcTT2g6cCmFmvs2THen8cPw1qlttQGVP26ty
         5gggrTWwKfqSHmiLu6A4I4WjJs7wRg+QPUrRwusvQTO/9jOYoTjdWlB7zSrvfTfRqFZ1
         QGtwAOXyHHp5yM20zYYO84TybVvx1u7JZgOw9BGky8vAW1JELS2xw3TTbfZoBYj1j2Tw
         6mXoVoZFRl/+htOKehJhLPKYTG/W6xVnRF/VdvKGnIt2TQQ3lh9fsuEjehTozjQm1Ffe
         +4xA==
X-Forwarded-Encrypted: i=1; AL+hErEyl3ZmNysSSPklwyRAFcGYYc3AKBig1kT8ohz2sYKTOBs3elwXV2BZ7hujc0qBJOpeRQ8bmWKf6C2yAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0he8xC7ZgMx0XjGLqjZYOjR0zAl1IF95Hzu0HWMFnrqbBCL7a
	xVZNG3EWHF5vrRMC/NKXSmZzoS/26457jji0eTT4pvIxp82sG64yYGKY/wfA142PENFxviJPQJG
	gxY+gpgxf8A==
X-Gm-Gg: AZFdTZelxDXuKE/nnRHsyFFByhq5mJT8e7zM1I/HC8nbJBe4gHQmGT2lhwWTK4HsMs+
	OwN89LkK8/SnWPFWyjGYt47+fIp8Uo01unsle2RReWkfCD748PE/dc4NhCgSvqzepO543r7/MwV
	6HV64N/AU++fBLnu9o9N/Mww2mCArvgCrFi1HC8Gj9EdJEvdY3mWhLewUKen8+sy8gXnJl5Gn6K
	7MkGpNFxOl3wm4POjg4pt7roiRlSnlJtRGXEa6rteVW7L7dJVQyv34CIiXakEKv/WQqBRXp9KrR
	fp/ZOiu9dXcD11BAFsMe8bQ+hopcG5ORQm48mn/WgN54jO37P8MJDe32uYNbux+EfoArIqg4HML
	YB2JGgJ3PYQP0vK/xVB7APPH5jGWzw16uNaGYPJjk0y6p0Z2LIzqX7SG3Khyh0cnrIxnJV423Wv
	rVOzF2dlgfqeQjKtHvGQr1DKKJNG/BwvpHa53NigChEFoSIyc8VOJZRAAARfNvolcbVUuF5eCKn
	c2Su5Pau+N47o2XsgwKM1YL5e7fj3z7wubglDbmJi35oXHGOpnL7+Um3uQX4Uj3VsMOOI3idRHy
	0MAQLwpqF/qX5vN0sh0l2bhqSvX1rwVOay3n9644aQ==
X-Received: by 2002:a05:6402:371a:b0:6ba:9b7c:d897 with SMTP id 4fb4d7f45d1cf-6bcc1d0a519mr3648523a12.33.1796513866182;
        Sat, 05 Dec 2026 15:37:46 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123461206sm3231796a12.2.2026.12.05.15.37.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:37:43 -0800 (PST)
Message-ID: <40b6a315-a8d3-4586-89b8-e3fd9a66f419@suse.com>
Date: Sun, 6 Dec 2026 10:07:36 +1030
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
Subject: Re: [PATCH] btrfs: remove pointless prealloc in
 btrfs_add_inode_to_root
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
References: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
 <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com>
 <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
 <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com>
 <CAHk-=wjm7K060OUBcTW15043NoOA58R0MTcupNDwnNo_k-xswA@mail.gmail.com>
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
In-Reply-To: <CAHk-=wjm7K060OUBcTW15043NoOA58R0MTcupNDwnNo_k-xswA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/6 09:56, Linus Torvalds 写道:
> From: Linus Torvalds <torvalds@linux-foundation.org>
> Date: Sat, 5 Dec 2026 13:20:14 -0800
> Subject: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root
> 
> That pre-allocation only exists because the function used GFP_ATOMIC
> when inserting the xarray entry in the past due to running under the
> btrfs inode_lock spinlock.  See commit 310b2f5d5a94 ("btrfs: use an
> xarray to track open inodes in a root") that introduced the code.
> 
> But that spinlock was then removed in commit e2844cce75c9 ("btrfs:
> remove inode_lock from struct btrfs_root and use xarray locks") and the
> separate xa_reserve() call makes no sense any more.  Remove it, along
> with the now pointless 'prealloc' argument.
> 
> This was found because the code got the the xa_lock spinlock twice as
> much as it really needed, and it showed up in profiles.
> 
> Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>

Reviewed-by: Qu Wenruo <wqu@suse.com>


> ---
> 
> Ok, sending this out as base64-encoded certainly seemed to work, and
> lore is happy with it. But it makes it a completely unreadable mess
> for any human dealing with raw mailboxes.
> 
> And some testing seems to have figured this out: gmail does not
> honor RFC3676, and thinks that text/plain is reflowed by default.
> 
> But saying "format=fixed" - which is the actual *real* default by
> the standard - does seem to make gmail finally get it right in some
> limited testing.
> 
> So maybe this works. And maybe somebody inside gmail should be
> reading some actual SMTP standards instead of chewing on those
> interesting-tasting mushrooms.
> 

> @@ -3946,7 +3946,7 @@ static int btrfs_init_file_extent_tree(struct
> btrfs_inode *inode)

 > @@ -3956,18 +3956,11 @@ static int btrfs_add_inode_to_root(struct
 > btrfs_inode *inode, bool prealloc)


And unfortunately still wrapped.

Thankfully we have @suse.de mail boxes and don't need to bother the 
gmail hassles.

I'll manually fix the problem when merging.

Will push to for-next soon.

Thanks,
Qu
