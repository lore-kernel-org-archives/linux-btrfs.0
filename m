Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936102;
	b=PY2OwNBfnd3cjVibAbjta/a/E9WzTtJhnRGTwqa5mzqYgtAQv7pwJSfPvQtSpcGbdxCd
	 WjSnykeTp/lcLGirl27jtKJg7xYgIAJfZhM9V6J72JHRdgxb9uSutNBFkwfYrd8xiTH52
	 qlBhTxZRyJ5DwL/ermGMoP8se1wVRv+2GxWayDMX2KZyUtGSyhWWcszuZXUOer9W2eb7h
	 UOBrKbMb3bQSkyL8lynvUTs1TxjOkiQrNkoT6HZDqJ/EsSErTMKEETDLZOI6Y0s6ztp9V
	 5jDjsI0FNFCWFfqTrhdEA1WDSGPgxyA+aFiSm+JnVn2HiG/lZRegQO3cZCECGYMSqVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CootY07FSGtMiVMVZC9k6docdx4Df66Dby6gv4uhPT4=;
	b=TPQCUqwgsFW3BARRu7wc0Bfh7xqyzsdAmRrDvaAaQQYg4+qNQ25MoU24wO537CdkU3bN
	 PRnvEkPvPOIiQ36cc2vGXBR1fkRdSVx6VxHr9QB6OIRi0QANARknPRiORXKrMONbKe0oP
	 1Sp8sSHI2d4vV39acNDpQXEkjfonCyyAAwveb0rmKl/jCYXUq2EBsAkX8+8M7whLC0a+3
	 F3IDlCcTWsLAiwXie3ySLfLa+jqKq2BsAHiom3wg7mLiuit3U+XH9T76lO0NyiXCXJZOY
	 iiUKQz6hPmFUxLnWyRuMVBvVHlcSZZ6HLMsxmcBZ2EyXGLauj03eae3yXDwNIR+AUUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fTQhAS13;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BCC606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 20:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6BCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fTQhAS13
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55ae474103so41266066b.3
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 12:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796936100; x=1797540900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CootY07FSGtMiVMVZC9k6docdx4Df66Dby6gv4uhPT4=;
        b=fTQhAS13Bd1E0lwj+GSVx+lHYc/UgBosZovd8mXvDSdIE7Fp8n9/2S6wNgLKdcvsFq
         hbkuPmlXFpdBj5EicJcF1+umr25KjpQEvP9d/eQX2UBgGlOg7qgZP+eib2KPF6bJfpwv
         TAljERWGaECK/qGzJLezmo+P++q0e3RtI2PPqIl/+r7Z10gi2TwJpgrqigOYzXbh5FR1
         zPKseKjSdbqPh4gNRr2eUBVh9YI2tLy7oxzbYprv6UT4lGP2xtW5NEyNSgS25wBEn7ga
         BTRw8Ft8D4P+TXZr6aYYVtku+/ZPifTE/0Kgev7c5FjepP5bIWrV7s5AIav/p8E7RfqZ
         6Ezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936100; x=1797540900;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CootY07FSGtMiVMVZC9k6docdx4Df66Dby6gv4uhPT4=;
        b=sf1Ylrz3BVVeRGVU8P4APnPVZq8J4NDnksC7fthRnClfSFfH6yYFwMyMUeZ/yrr376
         cauhk/++CZwLcrbVw3jQyiH+L6Y0BnC5RbaGBLq4DUS9HxXZ+svDWmmUjIVqbddmacFp
         9M28C8L8PSvV+sPjHc4rXI9aGKL3dVmRie+SsoY2+2f7l9+Pp4aVz9/hy6oKJRTwcXAm
         NemLtjh74+RNImLmiV8k5mzZ0KNEC1HcPmRvrjErzEaxMUnWXBvIcTw3D7uxm4BevoGK
         SN9m3U1uNKIvkrFXa+9fHSAf+apnlx4fXDT5sXorv+PEOsrIzMDE7VfbdSb1idjvpSc6
         oYuw==
X-Gm-Message-State: AB4q+uHAp2kzS4I0YDeauS4hutea9Lhejl0dMHhAkbFiknGqoBIod3oN
	MMKDBXsQXGJ2QvsA280hL4BoNASLbOQtRNK8TplQH7YccjwhK3uS52WEcfeVumBxBGg=
X-Gm-Gg: AZFdTZfb338zcw+oUfhdTI+m7QznNv8NGF0axUXZShLegXMV+Ijz8oPWG87cSZvUSUA
	LsewG3Ai2XuRDRh5Kf25BQJ3s1p6TubKPSd43yn7ZEc2EIpQmf+QyIFFVfVie+O8SdunOPSiIBk
	/8IPTI+6VckQH2vIgyFmc+B2m4mBHqnbPtpR+Pp7KcU1MyEYD3GG2+7HAFOYpnTatKkTEj8BKA9
	iY9UkESrivGbl5gKbshQErv+tAFyZ66c4Um3KShny4nhwzw3fXsW6E3+49rBF49+kK91XijzkrZ
	Yfb5qcrhZWOSMZkft1aptyvhNaRplq49aHgbE8O2lkz1JgiL0NP/O4Bg4cL3io9WoyKGYpbInfK
	9B+HNEKMF+mMIzvvgvSQGjEiBM3GsmvrD/6RmSCOGAcrQ8EV7n+6opwGccoNPhwRXPmOeVYd/kV
	FTR9VlJdH+X3MtxDCuNRtdqvqlcDx9yWJsMKy2IYyBFXwLV/QNgIIhXXY4Lt2F+SmyUPJxCbs1O
	+BwCO8rLwykqUd10D4XLB8hk6pClKKP+IozISdnmr+eW+6sNuzJtBSnjk95Nb5rKMw0IXsoKeJm
	XmWI5uuPgna/MYl5qrWlqQ==
X-Received: by 2002:a17:906:c14d:b0:c55:854c:3735 with SMTP id a640c23a62f3a-c55d10df8aemr28780566b.9.1796936099530;
        Thu, 10 Dec 2026 12:54:59 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc1c27absm235963a91.4.2026.12.10.12.54.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:54:58 -0800 (PST)
Message-ID: <0af75049-5f9f-4dc0-8e19-cfafb1eb46ae@suse.com>
Date: Fri, 11 Dec 2026 07:24:51 +1030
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
Subject: Re: [PATCH v2] btrfs: tree-checker: ensure chunk stripes layout
 matches the profile
To: Daniel Vacek <neelx@suse.com>
Cc: linux-btrfs@vger.kernel.org, Piyus Kedia <piyus@iiitd.ac.in>
References: <06241ebabae1513e11304ed0f4f1c5f191dea5f9.1796693183.git.wqu@suse.com>
 <CAPjX3FdB-Zz4BTsN8yN7SOuq2hJEkf2xNx5sF8K=9753Ya8eKA@mail.gmail.com>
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
In-Reply-To: <CAPjX3FdB-Zz4BTsN8yN7SOuq2hJEkf2xNx5sF8K=9753Ya8eKA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/10 21:14, Daniel Vacek 写道:
> On Tue, 8 Dec 2026 at 02:27, Qu Wenruo <wqu@suse.com> wrote:
>> For multi-stripe profiles (everything other than SINGLE), they all have
>> some requirements on where the stripe can land:
>>
>> - For DUP, all stripes should be on the same device
>>
>> - For RAID*, all stripes should be on different devices
>>
>> Add such check to tree-checker, so that we can reject stupid chunk
>> layout, e.g. RAID1C3 with all stripes on the same device.
>>
>> Reported-by: Piyus Kedia <piyus@iiitd.ac.in>
>> Link: https://lore.kernel.org/linux-btrfs/20261207140632.2586581-1-piyus@iiitd.ac.in/
>> Signed-off-by: Qu Wenruo <wqu@suse.com>
>> ---
>> Changelog:
>> v2:
>> - Fix the condition before calling valid_stripes()
>>    As partially remapped chunks can still have stripes, but will skip the
>>    valid_stripes() checks.
>>
>>    Change the check to "num_stripes" so that partially remapped chunks
>>    will still go through the devid checks.
>> ---
>>   fs/btrfs/accessors.h    |  4 ++--
>>   fs/btrfs/tree-checker.c | 47 +++++++++++++++++++++++++++++++++++++++++
>>   2 files changed, 49 insertions(+), 2 deletions(-)
>>
>> diff --git a/fs/btrfs/accessors.h b/fs/btrfs/accessors.h
>> index 8938357fcb40..4f35c46bf1a1 100644
>> --- a/fs/btrfs/accessors.h
>> +++ b/fs/btrfs/accessors.h
>> @@ -187,7 +187,7 @@ BTRFS_SETGET_STACK_FUNCS(stack_chunk_sub_stripes, struct btrfs_chunk,
>>   BTRFS_SETGET_STACK_FUNCS(stack_stripe_devid, struct btrfs_stripe, devid, 64);
>>   BTRFS_SETGET_STACK_FUNCS(stack_stripe_offset, struct btrfs_stripe, offset, 64);
>>
>> -static inline struct btrfs_stripe *btrfs_stripe_nr(struct btrfs_chunk *c, int nr)
>> +static inline struct btrfs_stripe *btrfs_stripe_nr(const struct btrfs_chunk *c, int nr)
>>   {
>>          unsigned long offset = (unsigned long)c;
>>
>> @@ -215,7 +215,7 @@ static inline void btrfs_set_stripe_offset_nr(struct extent_buffer *eb,
>>   }
>>
>>   static inline u64 btrfs_stripe_devid_nr(const struct extent_buffer *eb,
>> -                                        struct btrfs_chunk *c, int nr)
>> +                                       const struct btrfs_chunk *c, int nr)
>>   {
>>          return btrfs_stripe_devid(eb, btrfs_stripe_nr(c, nr));
>>   }
>> diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
>> index 89eaf7e724a5..eee3c089129d 100644
>> --- a/fs/btrfs/tree-checker.c
>> +++ b/fs/btrfs/tree-checker.c
>> @@ -956,6 +956,48 @@ static bool valid_stripe_count(u64 profile, u16 num_stripes, u16 sub_stripes)
>>          }
>>   }
>>
>> +static u64 get_stripe_devid(const struct extent_buffer *leaf,
>> +                           const struct btrfs_chunk *chunk,
>> +                           u16 stripe_nr)
>> +{
>> +       if (leaf)
>> +               return btrfs_stripe_devid_nr(leaf, chunk, stripe_nr);
>> +       return btrfs_stack_stripe_devid(btrfs_stripe_nr(chunk, stripe_nr));
>> +}
>> +
>> +static bool valid_stripes(const struct extent_buffer *leaf,
>> +                         const struct btrfs_chunk *chunk,
>> +                         u64 type, u16 num_stripes)
>> +{
>> +       /* Dup stripes should be on the same device. */
>> +       if (type & BTRFS_BLOCK_GROUP_DUP)
>> +               return get_stripe_devid(leaf, chunk, 0) ==
>> +                      get_stripe_devid(leaf, chunk, 1);
>> +
>> +       /*
>> +        * Other multi-device raid profiles should all have their stripes
>> +        * on different devices.
>> +        */
>> +       if (type & (BTRFS_BLOCK_GROUP_RAID0 |
>> +                   BTRFS_BLOCK_GROUP_RAID56_MASK |
>> +                   BTRFS_BLOCK_GROUP_RAID1_MASK |
>> +                   BTRFS_BLOCK_GROUP_RAID10)) {
>> +               for (int cur = 0; cur < num_stripes; cur++) {
> 
> Just a nit, `cur` could begin with 1. Other than that, it looks good to me.

Indeed, I'll get it updated during merge.

Thanks for the review,
Qu

> 
> Reviewed-by: Daniel Vacek <neelx@suse.com>
> 
> Thanks.
> 
>> +                       const u64 cur_devid =
>> +                               get_stripe_devid(leaf, chunk, cur);
>> +
>> +                       for (int prev = 0; prev < cur; prev++) {
>> +                               const u64 prev_devid =
>> +                                       get_stripe_devid(leaf, chunk, prev);
>> +
>> +                               if (prev_devid == cur_devid)
>> +                                       return false;
>> +                       }
>> +               }
>> +       }
>> +       return true;
>> +}
>> +
>>   /*
>>    * The common chunk check which could also work on super block sys chunk array.
>>    *
>> @@ -1143,6 +1185,11 @@ int btrfs_check_chunk_valid(const struct btrfs_fs_info *fs_info,
>>                          type & BTRFS_BLOCK_GROUP_PROFILE_MASK);
>>                  return -EUCLEAN;
>>          }
>> +       if (unlikely(num_stripes && !valid_stripes(leaf, chunk, type, num_stripes))) {
>> +               chunk_err(fs_info, leaf, chunk, logical,
>> +                         "invalid stripe(s) found for type 0x%llx", type);
>> +               return -EUCLEAN;
>> +       }
>>
>>          return 0;
>>   }
>> --
>> 2.56.1
>>
>>

