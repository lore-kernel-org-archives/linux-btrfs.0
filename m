Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624286;
	b=e3yW1JwPv/KAF0ENbNXQRZoTNNSAF5jeLXjCyr7f6HEQkaKhc1kD4ZSzO9xe/TsUCstK
	 1ZYTIV8J0K6xrTwJ0KfmFsQR54dPJGEFBtUGUMin2djDb5or96RXgYQjnrNs+BkL2NwLe
	 9ANlOo5nAfPlLrTpgMsXctxi4qVUmMAKDkMyYxGFmGzTwb57ZcRacptfMOckA7W/ir3gq
	 hKvDieLK434oUmyjlbf+4o3tkUfw/UlDx0YLIgRTuT93fEDuEDgtKTpSa9M/NW0haoB/X
	 c82CbpLrcdjMmpozKUv9ruabhlzRK1yl2EyGXXo5KaPsrKB+cSgEPhay4sRwm1F91Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f3XqQuUcLuTzIBj526ed9LrnfT6ilmgck9I9NfFheoc=;
	b=BMpMwL81SVhiSyC5inxHhL5K5otG78gdLgnUiZXqmLNYnFfVg+MrKHgWUL4yRqg280iX
	 ftQonqSZ/xLIQJ8s5/ZVn+AHbGxNDHr6qF5Rl+3XX3fQN/ZJCoyMDa5NLOWpp8pjYTaI0
	 soORkK3vWJUsS2UsYq9UQBLImNnH+dJC4GR/jPK9Fn6tjmtlAPxj0vJMEqn3W7DnzEnip
	 62eHOWlCwDwLOdyU9NPU6+ULhDiWtQJy0oap30PnKiJ55La3m71cXUkZIVaEUsn1vOGKu
	 SmUtKj7izjFQak7WSH4jgaaGTA/TjvHP5qfEYFqyQ4Hs8JmWpfEICSuldJOLJLy9ZWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DeU2sYa0;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C2C606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 06:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DeU2sYa0
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3606983a12.2
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 22:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796624284; x=1797229084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f3XqQuUcLuTzIBj526ed9LrnfT6ilmgck9I9NfFheoc=;
        b=DeU2sYa0cir40drREhisixb9zGQ32mDqtY46Rayo3KKn+XZNcG2N0pvRTN7v4BmFuO
         ci7Iz8gboPfmSSVJS7EEsCfc+bveFFPqQUJyOH2efGYVSDK3vq3gFBOTNgmeTV2ELh5Q
         uvKDPomIvqG1MYSfx23tZA9A0WnSzkrHOmVESEaAkGOB0MUdfA/oTR9CzsjmLVnvgy/k
         mOmn6hXM7Eq9guoaFofDKYg+g8yDkubt/CdzVZeyvokEC6/drCXzSgkIEkH9h3i+OQn3
         krVWvZAZclO0bzqdZAD447d3V688/+Q+WhcHVF58ruEz/csAeKYM68rFPaiDB3iaPybd
         0Mqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624284; x=1797229084;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f3XqQuUcLuTzIBj526ed9LrnfT6ilmgck9I9NfFheoc=;
        b=Sgm5sbH3xMG53f+ulX/nVe6oRRQsf392lgSokP/M5+VbSyduGFOKy8xBNP5PLcnwYN
         JG/XMA+lOdmFbUknDzgRZPei8FDDIeB29k9XuthOafdGbZRYTii/1z85mFf7kdcGmAW3
         bj6dSW+uLYLqSg2CaT4GOdi3uTy498gUISUtaiQHF38hfInwcebkFWibYyTm5x869ZUd
         5y/ET66URGDW8K+Ntb0Qtj0GO3dbWRwIQmSWv/zmmTu6oCWIM+VOf8UA2AjkwGsMYEJo
         aqGa6Vik1Kop6Tl3PpWNeQlYIV/sQOdFkR1gtQRyMq47Xx7/17jsp/0mi+tZ3JCXr5PR
         zENA==
X-Gm-Message-State: AB4q+uHBPVymhv9/eg5bXrzhilcmDfiDZpJmUPgOIRwHv1LT0zuPaAtj
	iwljTGVgbaGCfH7g98+5MjT1Ks9Q4EzU1scp7GZK0GrS/N2i8zso3mHZ5pPAZi9vuMw3JbF+xk8
	ah8I/Ibw=
X-Gm-Gg: AZFdTZc+Jkn+A3/E0bRSyRnjLwCQFo2cpDOA+cTT0Q83z0JbxBZhR/dz+iHxsuDp0GQ
	4quOxjG54lorH60P7kQSyIqVXr0dNPPnMdXrKzg4uL99vibS6j0cGK/Z/5aM9lKYACawKAInHDK
	qvGdjFJEwkLGBAj/Wj9QrxZVzGWBEnF+rZ0CBN5fLyYJL6KO3mvIJA5egyGf4kfR5t9aZHD1oMM
	qUSPFRM5D2JJfugYK/YJqJt+AwvOJcWSLapvyV77eQforsxGbOATO13y5jO9/AEzb4vODCaf4Ea
	mgjPjMArH4LTfVTmVwdCg/0rGt7lix/UML7jaIQLnba7EIwwoUOiJwH/kyIe3q7pxEOVNYvL8bW
	CV7iwXaqelwtVrPYrvPWziTsKBOkwztCdkYwzSbOFMScA9YfXS5gavr2eOuzwaHIeiK2qsNLOR8
	b2dp7NWZYFVaMWJuknqd23uSp5c5ZPS+2jpPft9YJt0rSiuCVf7vD1ghGbQlt9w1uyJIIqmCg+C
	MgXLVgP5Cb+OlA6PL2ICgsvkCyGOZZ0lw8Z7FiUYcq5q43kN6pjuEy0nWoJ0y3u2AVjdbVT2xVY
	8DZtrSaZMrDQk0F7Qv5myp0GR31q+f3CT5/QtTNSh08=
X-Received: by 2002:a05:6402:3719:b0:6bc:6c5c:c83e with SMTP id 4fb4d7f45d1cf-6bcc192c338mr5468822a12.38.1796624284382;
        Sun, 06 Dec 2026 22:18:04 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c186sm43176575ad.31.2026.12.06.22.18.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 22:18:03 -0800 (PST)
Message-ID: <a2b1fd21-3369-47c3-8b2b-8652ce45f55f@suse.com>
Date: Mon, 7 Dec 2026 16:47:59 +1030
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
Subject: Re: [PATCH] btrfs: qgroup: do not leak reserved space for
 quick_update_accounting()
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Cc: Dylan Deng <cucdylandeng@gmail.com>
References: <ec6d89c8443c906939f472483bfb17027803f39b.1796621784.git.wqu@suse.com>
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
In-Reply-To: <ec6d89c8443c906939f472483bfb17027803f39b.1796621784.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/7 16:06, Qu Wenruo 写道:
> @@ -1555,7 +1554,6 @@ static int __qgroup_excl_accounting(struct btrfs_fs_info *fs_info, u64 ref_root,
>    *
>    * Return 0 for quick update, return >0 for need to full rescan
>    * and mark INCONSISTENT flag.
> - * Return < 0 for other error.
>    */
>   static int quick_update_accounting(struct btrfs_fs_info *fs_info,
>   				   u64 src, u64 dst, int sign)
> @@ -1566,12 +1564,9 @@ static int quick_update_accounting(struct btrfs_fs_info *fs_info,
>   	qgroup = find_qgroup_rb(fs_info, src);
>   	if (!qgroup)
>   		goto out;
> -	if (qgroup->excl == qgroup->rfer) {
> -		ret = __qgroup_excl_accounting(fs_info, dst, qgroup, sign);
> -		if (ret < 0)
> -			goto out;
> +	if (qgroup->excl == qgroup->rfer)
>   		ret = 0;
> -	}
> +	qgroup_try_excl_accounting(fs_info, dst, qgroup, sign);

Sashiko had a review that this can lead to double accounting with the 
following qgroup layout:

       /- 1/1 -\
  0/5 -         - 2/1
       \- 1/2 -/

But that review is just wrong.

The sequence inside qgroup_try_excl_account() would be:

- 0/5 added to qgroup_list

- Update numbers/rsv for 0/5
- Add parents qgroup (1/1 and 1/2) into qgroup_list
   Now the remaining items in qgroup_list are 1/1 and 1/2.

- Update numbers/rsv for 1/2
- Add parents qgroup (2/1) into qgroup list
   Now the remaining items in qgroup_list are 1/2 and 2/1.

- Update numebrs/rsv for 1/2
- Add parents qgroup (2/1) into qgroup list
   But 2/1 is already in qgroup_list, so nothing is changed.
   Now the remaining items in qgroup_list is 2/1 only.

   2/1 won't show up twice in qgroup_list.

- Update numebrs/rsv for 2/1
   No more parent, and 2/1 is already the last item in qgroup_list.

qgroup_iterator_add() has ensured the same qgroup won't show up in the 
same list twice, so no double accounting.

In this case, Sashiko is just incorrect.

>   out:
>   	if (ret)
>   		qgroup_mark_inconsistent(fs_info,

