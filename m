Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353462;
	b=EeYK/mCVmdYCT34Ih5ZZov7NUFTSMZktvTGUoTrGzUBHaN2QJJjQIq5AvYPYjn2EOyNM
	 1a9SKOuNgKKtPR8mW2A7JA4KcAFNSqVbiiw3TJf1Lc87o7zpPgFTA1WTjyBH7KRROpX8c
	 A71AhrWEkxWGoztBB03anzEZNSKMw0zTqvB65zoB/ZWwqYnHbjaIepYGVZIGyo+nK3lOS
	 LEjZgJEsBDzsaOgBa5kFB8ala95NVASrgY92nEOn/Lyn/4r+nWnchFJBNO8avX6MWteTV
	 Svb++0t8swV1ecW7WC/igyRScg9mIgCmZa62eQMNy0TERSPNs3lQuGeoZ9q4eIbL6gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353462;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4W7+nWJ682RnJ04HZS9o8Ta7htQ/myYDrnD5RTY28zA=;
	b=GRyxXzP8rT5K/AHuagGxoogrAI0DgbChOIRehn03UvDR23AQBMLhCpgD+bqwfGad/JoF
	 +ASnPGCyOO1D7RL/5qIeW/jN6iAVT8lQ45rym/X6BpOQJT+vawfwbm9eR5Cg0L/vZ0bEM
	 T1NlgzzJXWor8uUL+7WmWqfX31OdeJvhPyRKD7HztpqjXa6vuk4UfR3OVOZeGDLbzHtRi
	 utxGUAHJioq/7v6fQqTEuPAh6OzogfMr7mc+pIJR25wzbOf1IIPVtknTHdnihYS15wTig
	 gMP/DELYGrPOUBA9iiULcwUVa2EMV0mkrIAUv6cukIPy8x2Qdo0x+yEMpfOFe4pshgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlNPpGf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6AD606A327
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlNPpGf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40CEA1F01566
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 16:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353462;
	bh=4W7+nWJ682RnJ04HZS9o8Ta7htQ/myYDrnD5RTY28zA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BlNPpGf72a0AFKd4MhnkTxZkIlbTg59Qhj8Vayu93hf804GjMcHOcDMQbt5Y+bZfs
	 4B0RlWF7K3qfPxv3BH7WX52zZo+UKSYPJVTt1lj45wc/QSdjURLH1o23oIFPakjjfZ
	 1FpCEprhQ1EjRlb1IZ9RlmVl6ZZ2GLPVBt0nnMDZLDCuu8ymJNZgCXfaPJMSkUOHAM
	 qlhee9aY2iFoeeskkDOYDNJ0Xv+0YcMY/V5AsqGXn/v1LxmkjKIJe2kxZD8SzOP/tR
	 xhluQIsJ8r5laN2066fXr59d7bZ6+XqyUL4ppUnH2Rdt2XM6qtuNeeECVp4q2LHH1Q
	 tuUpBImAi5LLA==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so559063e87.3
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 08:51:02 -0800 (PST)
X-Gm-Message-State: AB4q+uHFUqb5+5YrIYzzNsnjnmnoVjtgk5sVWNOBwFit69r/LrlDdTgX
	GOOx4lXIp2l6YZuTYsu5X3c5rOH0gVB/F8S9NRS56smNEPrS7vKOWx9UdF4KPsFNGSL3/ixv8mE
	tfMgPw29kJlZOQLyBv77yp/edJkI4t5U=
X-Received: by 2002:a05:6512:3c94:b0:5bf:f39f:cfc1 with SMTP id
 2adb3069b0e04-5c53f036851mr1167223e87.31.1797353460707; Tue, 15 Dec 2026
 08:51:00 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797325049.git.wqu@suse.com>
In-Reply-To: <cover.1797325049.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Tue, 15 Dec 2026 16:50:24 +0000
X-Gmail-Original-Message-ID: <CAL3q7H66ic7hH0gP+kfcEBnKcTss29do71kj+mFSxW73RaPcqg@mail.gmail.com>
X-Gm-Features: Aa3M54rt63KZp00EYKybbyBD8bGMbiVUXopS8ciBEFW0CdQWbXczejZx0saPZY0
Message-ID: <CAL3q7H66ic7hH0gP+kfcEBnKcTss29do71kj+mFSxW73RaPcqg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] btrfs: validate qgroup levels
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:00=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
> [CHANGELOG]
> v2:
> - Add fixes tag for the first patch
>
> - Fix the incorrect qgroup level check condition in the second patch
>
> The first one is a low priority bug report from Sashiko, where unchecked
> src/dst pair can lead to incorrect in-memory relationship.
>
> The second one is to reject invalid relationships in tree-checker.
>
> Qu Wenruo (2):
>   btrfs: always validate the qgroup relationship before assign/delete
>   btrfs: tree-checker: validate btrfs qgroup relation key

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

>
>  fs/btrfs/qgroup.c       | 10 +++++++++-
>  fs/btrfs/tree-checker.c | 32 ++++++++++++++++++++++++++++++++
>  2 files changed, 41 insertions(+), 1 deletion(-)
>
> --
> 2.56.1
>
>
