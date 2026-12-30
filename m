Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604896;
	b=i39iwZxQnCDGi56rYD+9I72kTwi3mvIyQh+lPWgV6MgLA80VS0vsc8hgSt3oqSfLKTGS
	 xTq9BoHjd55/S6m8lgZcZ0j61Adf9Ry2nTU6/DnCJEVpjW1SQPPohfeFeC59n+8WtIvRv
	 l4j3rByss/F1ztjdZydR28prcGpwagRTcLcBFKbx/4f2yv3QGtPtLdHzMH5myVLPXwpTb
	 4x4hQos87JKD5uTXxPoh676RyMbVR8fSQ5Yin9RyI7sZZ1nNO9lYPmteCZ2dSCNlrRMDo
	 zU46CjnMWY+Z+d3fgKhn6N6grmnem4clV6bvhVuClB4ktRSZ1h9EunWE078Bw6qhWAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=i3ZFeQZ290gubUnEmrr1f5avPQqkD9Z3Bj4dM09xjCc=;
	b=bm3FEqLnGIjkRBnSRSLPlyhZi6qHPWtJJ54rIP8ALtSTcQ2XbqhB7QA/9gRTkoP1NWu2
	 vgFwmzQDORmMN7d7o8jrsxxB3KeopveR/buBrcF8Jmu0o35ZTlO/9CAtyaR2gzwnxlmWe
	 MMEBFdMdjhnth3SNz0zxwNb7OQOpZyKsqyEYdaGtdIZOsWKC/H2pL2nm07JKfG9N7DzVz
	 wfSYtv4hHdTU8oQzTtOnMlLaxxLgNNcZaKg1yjI3yBCT385pmKcd9ATh+5Y8akaY97mPo
	 YRuiiwa/NjrtnBxIHZibP0IQC7JlYTP0NzNfnI1mfbVsa4E0dMHdjuMQJzvQdk47eMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ET4K45oA;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2936B606A335
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 04:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2936B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ET4K45oA
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso48553835e9.3
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 20:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798604894; x=1799209694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i3ZFeQZ290gubUnEmrr1f5avPQqkD9Z3Bj4dM09xjCc=;
        b=ET4K45oAmaE1Jv04zAM/1rWA6cQWTe7O8kiby5K//BDQEaDH2VGLkHLHOvfYcxzlLb
         G8CSzRCyOM2Gn8PXDheFKqFVLKijs+/g9GTZ8I68SEd8Zkgf2QjqYKD1r2ung4A/K1S4
         iJptAEX/YvAY2fosl0A9ptX8Mw5aJ4XeAcBD2IHUDJesCdRERyjT88lKWZCbxSZ5NlKh
         WkAAR9KrsjvBvONecFKWp3xSnNfcnyGoI8jfO5pmL3f31j3TZibNZK2Y5+QgJ616fjzt
         zrSH3LxpB4jzHRhZgZhOhagBB1Yf/TUgC78LldD5NIbMPult6KXmkmBTRtfZ9ELnzjQo
         YSpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604894; x=1799209694;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3ZFeQZ290gubUnEmrr1f5avPQqkD9Z3Bj4dM09xjCc=;
        b=dCUxJij+eLPcxwwrm/AGU5KMgpYtg6hCIQdeubQXDgvdN85VI72IvKWNvi1dv/adVS
         ACQghkDnmxEwe3EYM89ApdxdqixF4AQ6RrDNAC38zZ0123y4nfszg31JjgZcYJKtTrDv
         eiKViS835Wp/xVAFXTLWZhxZiQBNL9SPzHAIIp9Kyt0w4pPX3ErskQJMpxTi0ibRwtzy
         23buvcjFjKRNkC2DmE972MAiIp7Z+3sfHI6E4C06MdjxbkW+g4an+bN1fmls7BxPKbUH
         3Y21xMcYJazbsJXCEzpuYYPe9jMQ+LGLgk0T1QADkDjpm6Nxqj9T7CnnJusnWSEYMpY7
         iNNQ==
X-Forwarded-Encrypted: i=1; AL+hErFcaLO0Fu7C547cEG80+UxeEZh6iIhzgaoleJzHeiSnL8n9Fs11bWVTR3IjdvO9wVkj0xm6Hhv177rvsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkNaUalhyWXE5FnBOCyyomSi/LpW7tgLJulx2SkxmSdZi9/OKq
	VpR5/nl8JCT8qpwZTT6Kn6fdiVmrytLN6ZHq258kjgMcb6nEf0xI8XFjV7XuaPQ5mkM=
X-Gm-Gg: AZFdTZdNCR8h/dE2ETEnqooU9Ju1oVXfXFiCmTssLbZPg76b1izEw2moLwzKcI4Jj+q
	oJ3VAUXMSXcxwRcZMzliOZBRRxyVgbKRWCKByHk0HdtRXBJlnVNLSbjS1pLLRerhVuKbX70AS3F
	qnizi9GZKKeI4f/iIcSI9mgbDQ5H5LsCAE69/Mhs9GfFc61w+aj5lDxI3xc6yHvciY3jc2ngtCC
	5KitahGLaUSjn4xltEcEZk6lyK3303lmQEd03tChvTxD/UA686iQzAhLPokqlIDouZ4PNnLaq0O
	hCwlzbFFxSQTPnxCBTETHW9WIsxlvtd6KmyJbDFacB5dKttZH6dSaE/tgit6n7IyPy1nCb3s0FR
	nTrYx2b/4hKkntSYHOvDu7jKkckY91THYTuyL4pCbiWhJJcGf5dWVqsL607eHFIqHIC4gKq/LcI
	3/pury+FpxIfge+OpftUf0oHABZMdBIHokPUka0AkkyIUpMXKVo6JivwD4Fxy87e9WevbwQqN5i
	RfWE5YSzFxPM9vxVUPfSeoa0m9ZB4IolsvDzCFYwyFXrwnUq9ogkmthZNZzkswwGQKiG7L4ax5B
	QkFfNOAPD+jvohxVtoluDXh34+O4m6c9f/cNl99h3r8=
X-Received: by 2002:a05:600c:e546:b0:4bd:84dc:6b53 with SMTP id 5b1f17b1804b1-4bdcf8b7745mr283840155e9.10.1798604894463;
        Tue, 29 Dec 2026 20:28:14 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm68516276eec.28.2026.12.29.20.28.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 20:28:13 -0800 (PST)
Message-ID: <f93e767a-ae01-458f-8c16-79cc66f1c6bf@suse.com>
Date: Wed, 30 Dec 2026 14:58:07 +1030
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
Subject: Re: [PATCH v2] btrfs: accept a list of rescue options again
To: Yifan Feng <evanfengff@gmail.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>, Christian Brauner
 <brauner@kernel.org>, Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Yifan Feng <yifan.feng@bytedance.com>
References: <20261230041623.8100-1-evanfengff@gmail.com>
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
In-Reply-To: <20261230041623.8100-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/30 14:46, Yifan Feng 写道:
> From: Yifan Feng <yifan.feng@bytedance.com>
> 
> The rescue options were added as a colon separated list, but a value
> with more than one name has been refused since the switch to the new
> mount API:
> 
>    # mount -o ro,rescue=nologreplay:ignorebadroots /dev/vda /mnt
>    mount: /mnt: wrong fs type, bad option, bad superblock on /dev/vda, ...
>    # dmesg | tail -1
>    btrfs: Bad value for 'rescue'
> 
> fsparam_enum() matches the whole value against the table of single
> option names.
> 
> btrfs_show_options() still prints the list, so a mount with several
> rescue options cannot be remounted either, because mount(8) passes
> every printed option back:
> 
>    # mount -o ro,rescue=nologreplay,rescue=ignorebadroots /dev/vda /mnt
>    # grep -o 'rescue=[^,]*' /proc/mounts
>    rescue=nologreplay:ignorebadroots
>    # mount -o remount,ro /mnt
>    mount: /mnt: mount point not mounted or bad option.
> 
> rescue=all prints six names, so the same happens to every mount made
> with it.
> 
> Take the value as a string and look up each name of the list, as the
> option did before the conversion.
> 
> Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Although sashiko has a low level complain about handling of "rescue=:", 
I think allowing the empty rescue string is fine.

Will push to for-next soon.

Thanks,
Qu
> ---
> v2: set the options directly in ctx; the two local variables of v1 are
>      gone (Qu Wenruo). A caller of fsconfig() that ignores the error of a
>      refused list keeps the names in front of the unknown one, as
>      discussed under v1.
> v1: https://lore.kernel.org/r/20261229215216.53298-1-evanfengff@gmail.com
> 
> Tested in QEMU on x86-64 and arm64 with util-linux mount(8): the lists
> mount and the remounts work. Found and written with the help of an AI
> coding assistant.
> 
>   fs/btrfs/super.c | 95 +++++++++++++++++++++++++++---------------------
>   1 file changed, 53 insertions(+), 42 deletions(-)
> 
> diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
> index b424cc836bd4..3bbb42ee76b3 100644
> --- a/fs/btrfs/super.c
> +++ b/fs/btrfs/super.c
> @@ -256,7 +256,7 @@ static const struct fs_parameter_spec btrfs_fs_parameters[] = {
>   	fsparam_flag("user_subvol_rm_allowed", Opt_user_subvol_rm_allowed),
>   
>   	/* Rescue options. */
> -	fsparam_enum("rescue", Opt_rescue, btrfs_parameter_rescue),
> +	fsparam_string("rescue", Opt_rescue),
>   	/* For compatibility only, alias for "rescue=nologreplay". */
>   	fsparam_flag("norecovery", Opt_norecovery),
>   
> @@ -590,49 +590,60 @@ static int btrfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
>   		if (ctx->commit_interval == 0)
>   			ctx->commit_interval = BTRFS_DEFAULT_COMMIT_INTERVAL;
>   		break;
> -	case Opt_rescue:
> -		switch (result.uint_32) {
> -		case Opt_rescue_usebackuproot:
> -			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> -			ctx->use_backup_slot = 1;
> -			break;
> -		case Opt_rescue_usebackup_slot_0:
> -		case Opt_rescue_usebackup_slot_1:
> -		case Opt_rescue_usebackup_slot_2:
> -		case Opt_rescue_usebackup_slot_3:
> -			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> -			ctx->use_backup_slot = result.uint_32 - Opt_rescue_usebackup_slot_0;
> -			break;
> -		case Opt_rescue_nologreplay:
> -			btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
> -			break;
> -		case Opt_rescue_ignorebadroots:
> -			btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
> -			break;
> -		case Opt_rescue_ignoredatacsums:
> -			btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
> -			break;
> -		case Opt_rescue_ignoremetacsums:
> -			btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
> -			break;
> -		case Opt_rescue_ignoresuperflags:
> -			btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
> -			break;
> -		case Opt_rescue_parameter_all:
> -			btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
> -			btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
> -			btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
> -			btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
> -			btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
> -			btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> -			ctx->use_backup_slot = 1;
> -			break;
> -		default:
> -			btrfs_info(NULL, "unrecognized rescue option '%s'",
> -				   param->key);
> -			return -EINVAL;
> +	case Opt_rescue: {
> +		char *opts = param->string;
> +		char *p;
> +
> +		while ((p = strsep(&opts, ":")) != NULL) {
> +			int token;
> +
> +			if (!*p)
> +				continue;
> +			token = lookup_constant(btrfs_parameter_rescue, p, -1);
> +			switch (token) {
> +			case Opt_rescue_usebackuproot:
> +				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> +				ctx->use_backup_slot = 1;
> +				break;
> +			case Opt_rescue_usebackup_slot_0:
> +			case Opt_rescue_usebackup_slot_1:
> +			case Opt_rescue_usebackup_slot_2:
> +			case Opt_rescue_usebackup_slot_3:
> +				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> +				ctx->use_backup_slot = token - Opt_rescue_usebackup_slot_0;
> +				break;
> +			case Opt_rescue_nologreplay:
> +				btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
> +				break;
> +			case Opt_rescue_ignorebadroots:
> +				btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
> +				break;
> +			case Opt_rescue_ignoredatacsums:
> +				btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
> +				break;
> +			case Opt_rescue_ignoremetacsums:
> +				btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
> +				break;
> +			case Opt_rescue_ignoresuperflags:
> +				btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
> +				break;
> +			case Opt_rescue_parameter_all:
> +				btrfs_set_opt(ctx->mount_opt, IGNOREDATACSUMS);
> +				btrfs_set_opt(ctx->mount_opt, IGNOREMETACSUMS);
> +				btrfs_set_opt(ctx->mount_opt, IGNORESUPERFLAGS);
> +				btrfs_set_opt(ctx->mount_opt, IGNOREBADROOTS);
> +				btrfs_set_opt(ctx->mount_opt, NOLOGREPLAY);
> +				btrfs_set_opt(ctx->mount_opt, USEBACKUPROOT);
> +				ctx->use_backup_slot = 1;
> +				break;
> +			default:
> +				btrfs_info(NULL, "unrecognized rescue option '%s'",
> +					   p);
> +				return -EINVAL;
> +			}
>   		}
>   		break;
> +	}
>   #ifdef CONFIG_BTRFS_DEBUG
>   	case Opt_fragment:
>   		switch (result.uint_32) {
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

